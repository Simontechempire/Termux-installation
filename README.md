# FACELESS TECH — Termux Installation

A Termux source mirror, setup toolkit, and Android build workspace. The upstream source is kept in its original project folders; this repository does not pretend that one script or one APK is the entire Termux ecosystem.

## Source tree

- termux-app/: official Android terminal application source.
- termux-packages/: official package build system, package recipes, patches, and build helpers, including packages/, root-packages/, and x11-packages/.
- termux-tools/: official Termux command-line tools.
- termux-addons/: official Android add-on application sources (API, Boot, Float, Styling, Tasker, Widget, and X11).
- termux-projects/: related official projects such as proot-distro, Termux:API command-line package, services, GUI, and helper utilities.
- termux-repositories/: additional source repositories from the official Termux GitHub organization, including legacy/archived package collections and supporting tools.
- installer/: FaceLess Tech setup, package, storage, repair, developer-tool, and uninstall scripts.
- .github/workflows/: source import and Android build automation.

The import workflow clones the upstream repositories' default branches and copies their tracked working-tree files while excluding each repository's .git metadata. The upstream project names and license files are retained inside their source folders. These are source snapshots, not independent forks with upstream Git history.

## Source coverage and exclusions

The official Termux project documents that its source is split across multiple repositories. This mirror includes the Android app, add-ons, package build system, package-specific tools, documentation, and supporting source projects.

It intentionally does not mirror binary package archives, generated APT mirror contents, distfile caches, or repository backup dumps. Those are distribution/build artifacts rather than the maintainable source tree, and some are extremely large. Package recipes and build scripts are included; prebuilt .deb repositories are not.

Some upstream repositories are archived or legacy projects. They are retained as source snapshots for reference, not represented as currently maintained or recommended packages. Check each upstream repository's status before using or building it.

## Refresh the upstream source

Open Actions → Import Official Termux Source → Run workflow. The workflow can also run when its workflow file is updated. It validates key source directories and commits changes to main.

Upstream organization: https://github.com/termux

## Run the FaceLess setup scripts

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

## Android APK build

The Android workflow builds the upstream Termux app source and publishes a GitHub Actions artifact when a build succeeds. Check the Actions run for the actual result; a configured workflow is not proof that an APK has built successfully.

The current build retains Android application ID com.termux. It is not a separate com.facelesstech.terminal application and may conflict with an existing Termux installation. Do not install it over your working terminal without backing up your data and understanding Android signing-key compatibility.

Changing the package ID safely requires rebuilding the bootstrap and aligning package prefixes and all add-ons; changing only the display name is insufficient.

## Licensing and attribution

Termux components are distributed under different licenses. Keep each upstream license and copyright notice with its source. Before redistributing binaries or modified source, inspect the license in the relevant component folder and comply with its terms. This repository does not claim ownership of upstream Termux code.

## Safety

The installer uses the Termux package manager. Review scripts before running them. No root access is required, and no script attempts to bypass Android sandbox permissions.
