# HY320 Custom Launcher

A reversible Android TV launcher customization for the HY320 projector variant used during this project. It is based on [CleanYourTV](https://github.com/Gathin23/cleanyourtv) and keeps the projector's stock launcher installed and available.

[Leia em português (Brasil)](README.pt-BR.md).

## What it changes

- Adds a six-column app grid and a translucent glass dock.
- Adds a shortcut to the stock launcher.
- Rotates three owner-created wallpapers every two minutes, with a one-second crossfade.
- Routes the HDMI selector through the projector's native HDMI activity. End-to-end video was not verified with an active HDMI source.
- Does not flash firmware, require root, or bundle third-party apps.

## Hardware and tested status

The documented unit was observed running Android 11 / SDK 30. The owner reported one HDMI input, one USB port, and one P2 jack. HY320 products vary; see [hardware notes](docs/HARDWARE.md). The launcher and HDMI activity were used on the target unit. The HDMI activity displayed “No signal” during the check, and the current wallpaper replacements were checked locally only. No performance benchmark is available.

## Build and install

See the complete [installation guide](docs/INSTALL.md). In short, install JDK 17, Android SDK/platform tools and Python 3, enable ADB debugging on the projector, create the helper environment, then run the build/install script with `STOCK_LAUNCHER=none`. This makes the custom launcher the Home default while leaving the stock launcher package enabled. Replace the `TV_HOST` placeholder with the projector's current address.

```sh
python3 -m venv tools/venv
tools/venv/bin/pip install -r tools/requirements.txt
export TV_HOST="IP_DO_PROJETOR"  # replace with its current LAN address
STOCK_LAUNCHER=none ./launcher/build-and-install.sh
./tools/theme.sh ./themes/hy320-glass
```

The Windows PowerShell equivalents are in [the installation guide](docs/INSTALL.md). The scripts compile from source; no APK is distributed. Review the commands and read the recovery steps before installation.

## Repository layout

- `launcher/` — Android launcher source and Gradle wrapper.
- `tools/` — ADB communication and theme-transfer helpers.
- `themes/hy320-glass/` — layout, rotation settings and wallpapers.
- `docs/` — hardware profile, modifications, install, restore, security, status, troubleshooting and app-source notes.

## Privacy and licensing

No Wi-Fi credentials, personal account data, ADB keys, signing keys, device IP, serial number, or APK/APKM files are included. The launcher source is MIT-licensed; third-party notices are retained. The three wallpapers are credited in their folder but are not covered by the code license. See [security notes](docs/SECURITY.md).
