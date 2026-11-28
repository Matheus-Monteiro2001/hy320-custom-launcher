#!/usr/bin/env bash
# HY320 Launcher Installer v1.0.0 — installs the project launcher and current theme only.
set -Eeuo pipefail
VERSION="1.0.0"
usage() {
  cat <<'HELP'
HY320 Launcher Installer v1.0.0

Usage:
  ./HY320-Launcher-Installer-v1.0.0.run          Install the launcher and theme
  ./HY320-Launcher-Installer-v1.0.0.run --verify Verify the embedded files only
  ./HY320-Launcher-Installer-v1.0.0.run --help   Show this help

Host requirements: Bash, Android platform-tools (adb), tar, and sha256sum or shasum.
Target requirements: Android 8 / SDK 26 or newer, ADB over the local network, and the
projector's native com.softwinner.awlivetv HDMI component. Only the HY320 unit running
Android 11 / SDK 30 was documented. No third-party apps are bundled.
HELP
}
case "${1:-}" in --help|-h) usage; exit 0 ;; --verify|"") ;; *) usage >&2; exit 2 ;; esac
SELF="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/$(basename -- "${BASH_SOURCE[0]}")"
PAYLOAD_LINE="$(awk '$0 == "__HY320_LAUNCHER_PAYLOAD__" { print NR + 1; exit }' "$SELF")"
if [[ -z "$PAYLOAD_LINE" ]]; then echo "ERROR: embedded installer payload is missing." >&2; exit 1; fi
for command in tar awk; do command -v "$command" >/dev/null 2>&1 || { echo "ERROR: required command not found: $command" >&2; exit 1; }; done
if command -v sha256sum >/dev/null 2>&1; then HASH_TOOL=sha256sum
elif command -v shasum >/dev/null 2>&1; then HASH_TOOL="shasum -a 256"
else echo "ERROR: install sha256sum or shasum." >&2; exit 1; fi
WORKDIR="$(mktemp -d "${TMPDIR:-/tmp}/hy320-installer.XXXXXX")"
trap 'rm -rf -- "$WORKDIR"' EXIT HUP INT TERM
tail -n +"$PAYLOAD_LINE" "$SELF" | tar -xz -C "$WORKDIR"
(cd "$WORKDIR" && $HASH_TOOL -c SHA256SUMS >/dev/null)
if [[ "${1:-}" == "--verify" ]]; then
  echo "Installer payload verified (version $VERSION). No projector was contacted or changed."
  exit 0
fi
command -v adb >/dev/null 2>&1 || { echo "ERROR: adb not found. Install Android platform-tools first." >&2; exit 1; }

read -r -p "Projector IP/host (not saved): " TV_HOST
if [[ ! "$TV_HOST" =~ ^[A-Za-z0-9.-]+$ ]]; then echo "ERROR: enter an IPv4 address or hostname." >&2; exit 1; fi
read -r -p "ADB port [5555]: " TV_PORT
TV_PORT="${TV_PORT:-5555}"
if [[ ! "$TV_PORT" =~ ^[0-9]{1,5}$ ]] || (( TV_PORT < 1 || TV_PORT > 65535 )); then echo "ERROR: invalid ADB port." >&2; exit 1; fi
TARGET="$TV_HOST:$TV_PORT"
adb start-server >/dev/null
adb connect "$TARGET" || true
state="$(adb -s "$TARGET" get-state 2>/dev/null | tr -d '\r' || true)"
if [[ "$state" == "unauthorized" ]]; then
  read -r -p "Accept the ADB authorization prompt on the projector, then press Enter: " _
  state="$(adb -s "$TARGET" get-state 2>/dev/null | tr -d '\r' || true)"
fi
if [[ "$state" != "device" ]]; then echo "ERROR: ADB is not connected and authorized. Enable network debugging and retry." >&2; exit 1; fi
SDK="$(adb -s "$TARGET" shell getprop ro.build.version.sdk | tr -dc '0-9')"
if [[ ! "$SDK" =~ ^[0-9]+$ ]] || (( SDK < 26 )); then echo "ERROR: Android SDK 26 or newer is required; no install was attempted." >&2; exit 1; fi
if ! adb -s "$TARGET" shell pm path com.softwinner.awlivetv 2>/dev/null | grep -q '^package:'; then
  echo "ERROR: the projector's native HDMI component was not found; no install was attempted." >&2; exit 1
fi
cat <<INFO

This installer will:
  - install/update com.gathin.tvhome (launcher 3.6, versionCode 15)
  - apply the hy320-glass theme and its current wallpaper collection
  - keep the original HTC launcher and the two HTC networking services enabled if present
  - set the custom launcher as the Home default

It does not disable or uninstall apps, install third-party apps, change Wi-Fi, request account
credentials, flash firmware, root the projector, or reboot it. The address you entered is used
only for this ADB session. The stock launcher remains installed and enabled.
INFO
read -r -p "Continue? [y/N] " CONFIRM
case "$CONFIRM" in y|Y|yes|YES|s|S|sim|SIM) ;; *) echo "Cancelled; no changes made."; exit 0 ;; esac

# Keep the stock launcher and network-related services enabled on the documented firmware.
for package in com.htc.htclauncherhighenglishd08 com.htc.eventuploadservice com.htc.storeos; do
  if adb -s "$TARGET" shell pm path "$package" 2>/dev/null | grep -q '^package:'; then
    adb -s "$TARGET" shell pm enable --user 0 "$package" >/dev/null
  fi
done
adb -s "$TARGET" install -r "$WORKDIR/launcher.apk"
URI_ROOT="content://com.gathin.tvhome.theme"
STAGE_ROOT="/data/local/tmp/hy320-installer-$$"
write_theme_file() {
  local local_file="$1" relative_path="$2" stage_path="$3" expected actual output
  expected="$(wc -c < "$local_file" | tr -d '[:space:]')"
  adb -s "$TARGET" push "$local_file" "$stage_path" >/dev/null
  output="$(adb -s "$TARGET" shell -T "content write --uri '$URI_ROOT/$relative_path' < '$stage_path'" 2>&1 || true)"
  case "$output" in *"Unsupported operation"*|*"Error while accessing provider"*|*"Error:"*)
    adb -s "$TARGET" shell rm -f "$stage_path" >/dev/null 2>&1 || true
    echo "ERROR: projector refused theme file $relative_path: $output" >&2; return 1 ;; esac
  actual="$(adb -s "$TARGET" shell -T "content read --uri '$URI_ROOT/$relative_path' 2>/dev/null | wc -c" | tr -dc '0-9')"
  adb -s "$TARGET" shell rm -f "$stage_path" >/dev/null 2>&1 || true
  if [[ "$actual" != "$expected" ]]; then echo "ERROR: theme size verification failed for $relative_path." >&2; return 1; fi
}
# Remove stale collection images before writing the new three-image carousel.
adb -s "$TARGET" shell content delete --uri "$URI_ROOT/wallpapers" >/dev/null 2>&1 || true
write_theme_file "$WORKDIR/theme/wallpaper.jpg" wallpaper.jpg "$STAGE_ROOT-wallpaper.jpg"
for image in "$WORKDIR"/theme/wallpapers/*; do
  [[ -f "$image" ]] || continue
  write_theme_file "$image" "wallpapers/$(basename -- "$image")" "$STAGE_ROOT-$(basename -- "$image")"
done
printf 'hy320-installer-%s-%s\n' "$VERSION" "$(date +%s)" > "$WORKDIR/theme_revision"
write_theme_file "$WORKDIR/theme_revision" theme_revision "$STAGE_ROOT-revision"
write_theme_file "$WORKDIR/theme/config.json" config.json "$STAGE_ROOT-config.json"

HOME_RESULT="$(adb -s "$TARGET" shell cmd package set-home-activity --user 0 com.gathin.tvhome/.MainActivity | tr -d '\r')"
if [[ "$HOME_RESULT" != *Success* ]]; then echo "ERROR: Android refused to set the new Home activity: $HOME_RESULT" >&2; exit 1; fi
START_RESULT="$(adb -s "$TARGET" shell am start -W -n com.gathin.tvhome/.MainActivity | tr -d '\r')"
if [[ "$START_RESULT" != *'Status: ok'* ]]; then echo "ERROR: launcher did not start: $START_RESULT" >&2; exit 1; fi
if ! adb -s "$TARGET" shell pm path com.gathin.tvhome 2>/dev/null | grep -q '^package:'; then echo "ERROR: launcher package verification failed." >&2; exit 1; fi
adb disconnect "$TARGET" >/dev/null 2>&1 || true
echo
echo "HY320 Launcher Installer $VERSION completed. The custom launcher is Home; the stock launcher remains enabled."
echo "No third-party apps were installed. Install apps separately from Play Store or their official publishers."
echo "Wallpaper images: sequential rotation every 2 minutes, 1-second crossfade."
exit 0
__HY320_LAUNCHER_PAYLOAD__
