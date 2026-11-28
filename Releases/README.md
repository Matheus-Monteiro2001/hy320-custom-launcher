# HY320 Launcher Installer v1.0.0

Standalone package for installing the HY320 custom launcher and its current theme without cloning or compiling the source repository.

## Downloads

- [`HY320-Launcher-Installer-v1.0.0.run`](HY320-Launcher-Installer-v1.0.0.run) — executable self-extracting Bash installer (about 3.2 MB).
- [`SHA256SUMS`](SHA256SUMS) — SHA-256 checksum for the installer.
- [`HY320-Launcher-Installer-v1.0.0.sh`](HY320-Launcher-Installer-v1.0.0.sh) — readable installer source used to create the package.
- [GitHub Release assets](https://github.com/Matheus-Monteiro2001/hy320-custom-launcher/releases/tag/hy320-installer-v1.0.0) — direct downloadable assets.

## Version contents

- Installer version: `1.0.0`.
- Embedded custom launcher: `com.gathin.tvhome`, version `3.6`, version code `15`.
- Theme: `hy320-glass`, with the current configuration and three owner-supplied wallpapers. Wallpaper rotation is sequential every 2 minutes with a 1-second transition.
- Third-party apps: none. Streaming and utility app APKs are not included.

## Requirements

Host: Linux or macOS, Bash, Android platform-tools (`adb`), `tar`, and `sha256sum` or `shasum`. The ready-to-run installer does not support Windows; Windows users can follow the PowerShell source build instructions.

Projector: Android 8 / SDK 26 or newer, network ADB debugging enabled and authorized, plus the native HDMI component `com.softwinner.awlivetv`. The project documentation records one HY320 running Android 11 / SDK 30. Other firmware and hardware variants are not confirmed.

## Use

Download the `.run` file, then from a terminal in its download directory:

```sh
chmod +x HY320-Launcher-Installer-v1.0.0.run
./HY320-Launcher-Installer-v1.0.0.run --verify
./HY320-Launcher-Installer-v1.0.0.run
```

`--verify` checks embedded files only and does not contact the projector. Installation prompts for the current host/IP and ADB port, checks the target, and asks for confirmation before changes. It installs/updates the custom launcher, applies this theme, leaves the stock launcher and documented HTC network services enabled if present, then selects and starts the custom launcher. It does not save the address, change Wi-Fi, request account credentials, install third-party apps, root or flash firmware, or reboot the projector.

Read the [installation](../docs/INSTALL.md), [restoration](../docs/RESTORE.md), and [security](../docs/SECURITY.md) instructions first. If Android shows an ADB authorization prompt, accept it on the projector.

## Integrity and validation

Verify the downloaded asset with:

```sh
sha256sum -c SHA256SUMS
```

The package's shell syntax, help output, embedded payload integrity, and checksum were checked locally. The installer was not run on the projector for this release, so installation and device operation are not confirmed by this validation. No sensitive network address, credentials, account details, or ADB keys are embedded.
