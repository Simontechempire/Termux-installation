# FACELESS TECH — Termux Installation

A Termux setup toolkit and reproducible Android APK build pipeline based on the upstream Termux application.

## What this repository contains

- `installer/`: real package installation, developer tool setup, storage permission request, and package repair scripts for an already installed Termux environment.
- `.github/workflows/android-apk.yml`: builds the upstream Termux Android application from source and applies a FaceLess display-name patch. The APK is available as a GitHub Actions artifact.

## Important Android identity note

This first APK build intentionally retains the upstream Android application ID `com.termux`, because the Termux bootstrap binaries and runtime expect the Termux package identity and prefix. It therefore **cannot be installed alongside another Termux installation**. Back up your Termux home and understand the consequences before replacing an existing installation. Do not uninstall your working Termux installation just to test this build.

This workflow builds the real upstream terminal app and bootstrap, not a web terminal mockup. It does not yet provide a separately installable `com.facelesstech.terminal` fork. That requires a coordinated rebuild of the bootstrap packages and all package-prefix paths, not merely changing the Android label.

## Run the setup scripts

Inside an existing Termux installation:

```bash
pkg update -y
pkg install -y git
git clone https://github.com/Simontechempire/Termux-installation.git
cd Termux-installation
bash installer/install.sh
```

Repair package metadata/dependencies:

```bash
bash installer/repair.sh
```

## Build the Android APK

1. Open the repository's **Actions** tab.
2. Select **Build FaceLess Termux-based Android APK**.
3. Select **Run workflow**.
4. Wait for the build to finish.
5. Download the `faceless-termux-debug-apk` artifact from the completed run.

A push affecting the workflow, Android project folder, or README also triggers the build.

## Upstream project and licensing

This project builds from [termux/termux-app](https://github.com/termux/termux-app). Keep its upstream license and notices with redistributed builds. Review the upstream repository and license before distributing modified APKs.

## Safety

The installer uses the Termux package manager. Review scripts before running them. No root access is required, and no script attempts to bypass Android sandbox permissions.
