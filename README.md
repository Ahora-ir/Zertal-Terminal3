⚡ ZERTAL TERMINAL V3

<p align="center">
  <img src="assets/logo.png" width="220" alt="ZERTAL TERMINAL">
</p><h1 align="center">ZERTAL TERMINAL</h1><p align="center">
  <b>A Custom Terminal Environment for Termux</b>
</p><p align="center">
  <img src="https://img.shields.io/badge/VERSION-3.2.0-red?style=for-the-badge" />
  <img src="https://img.shields.io/badge/RELEASE-2026-black?style=for-the-badge" />
  <img src="https://img.shields.io/badge/PLATFORM-ANDROID-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/TERMINAL-TERMUX-blue?style=for-the-badge" />
</p><p align="center">
  <img src="https://img.shields.io/badge/SHELL-FISH-white?style=flat-square" />
  <img src="https://img.shields.io/badge/INSTALLER-BASH-black?style=flat-square" />
  <img src="https://img.shields.io/badge/MATRIX-RED-red?style=flat-square" />
  <img src="https://img.shields.io/badge/STATUS-STABLE-success?style=flat-square" />
</p>---

ABOUT

ZERTAL TERMINAL V3 is a customized terminal environment designed for Termux on Android.

Built with Fish Shell and Bash, it transforms the standard terminal experience into a personalized environment featuring a red Matrix effect, system information, visual status indicators, and a custom command prompt.

Designed by AHURA under the ZERTAL identity.

FEATURES

- Red Matrix digital rain effect.
- Custom ZERTAL ASCII-style terminal interface.
- Integrated logo rendering.
- Device manufacturer and model information.
- Android version and kernel information.
- CPU architecture detection.
- Battery status indicator.
- Storage usage indicator.
- Custom Fish shell prompt.
- Automatic startup configuration.
- Lightweight installation process.

SYSTEM REQUIREMENTS

Component| Requirement
Platform| Android
Terminal| Termux
Installer| Bash
Shell| Fish
Matrix| cmatrix
Logo Renderer| chafa
Utilities| coreutils, gawk
Git| Repository download

Library versions: Latest available packages from the configured Termux repositories.

INSTALLATION

01 — Update package lists and install dependencies

pkg update
pkg install git fish cmatrix chafa coreutils gawk

02 — Download the repository

git clone https://github.com/Ahora-ir/Zertal-Terminal3.git

03 — Enter the project directory

cd Zertal-Terminal3

04 — Run the installer

bash ZertalV3.sh

After installation, restart Termux to launch the ZERTAL environment.

---

PROJECT STRUCTURE

Zertal-Terminal3/
│
├── assets/
│   └── logo.png
│
├── ZertalV3.sh
├── Zertalv3.fish
└── README.md

VERSION INFORMATION

Property| Details
Project| ZERTAL TERMINAL
Version| 3.2.0
Generation| Third Generation
Release Year| 2026
Platform| Termux / Android
Installer| Bash
Main Shell| Fish
Matrix Theme| Red
Status Bars| Battery / Storage
Developer| AHURA
Brand| ZERTAL

NOTES

- The installer does not automatically download or install dependencies.
- Required packages must be installed separately.
- Existing tools and packages are not uninstalled by the installer.
- The project is designed for Termux.
- Telegram is not a project dependency.

---

<p align="center">
  <b>AHURA | ZERTAL</b>
  <br>
  <i>You see the name, not the story.</i>
  <br><br>
  <b>© 2026 ZERTAL TERMINAL</b>
</p>
