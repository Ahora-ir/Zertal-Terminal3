<p align="center">
  <img src="assets/logo.png" width="220" alt="ZERTAL TERMINAL V3">
</p><h1 align="center">⚡ ZERTAL TERMINAL V3</h1><p align="center">
  <strong>V3.2.0</strong> · Custom Terminal Environment for Termux
</p><p align="center">
  <img src="https://img.shields.io/badge/version-3.2.0-red?style=flat-square" alt="Version 3.2.0">
  <img src="https://img.shields.io/badge/release-2026-red?style=flat-square" alt="Release 2026">
  <img src="https://img.shields.io/badge/platform-Termux-red?style=flat-square" alt="Termux">
  <img src="https://img.shields.io/badge/shell-Fish-red?style=flat-square" alt="Fish">
  <img src="https://img.shields.io/badge/installer-Bash-red?style=flat-square" alt="Bash">
  <img src="https://img.shields.io/badge/matrix-Red-red?style=flat-square" alt="Red Matrix">
</p><p align="center">
  <strong>GitHub Repository</strong> ·
  <a href="https://github.com/Ahora-ir/Zertal-Terminal3/issues">Report an Issue</a>
</p>---

About

ZERTAL TERMINAL V3 is a customized terminal environment for Android, built for Termux and powered by Fish shell.

It combines a red Matrix startup animation, custom terminal identity, device information, battery and storage indicators, and image rendering with Chafa.

Features

- Red Matrix startup animation using CMatrix.
- Custom ZERTAL terminal interface.
- Logo rendering with Chafa.
- Device and Android system information.
- Battery and storage status indicators.
- Custom Fish shell prompt.
- First-run username configuration.
- Automatic Fish startup configuration.
- Backup of the existing Bash configuration.
- No automatic package installation by the installer.

Installation

«[!IMPORTANT]
Run the following steps in order inside Termux.»

01 · Install prerequisites

pkg update
pkg install git fish cmatrix chafa coreutils gawk

02 · Clone the repository

git clone https://github.com/Ahora-ir/Zertal-Terminal3.git

03 · Enter the project directory

cd Zertal-Terminal3

04 · Run the installer

bash ZertalV3.sh

Close and reopen Termux to start ZERTAL TERMINAL V3.

Project structure

Zertal-Terminal3/
├── assets/
│   └── logo.png
├── ZertalV3.sh
├── Zertalv3.fish
└── README.md

Installation paths

Item| Destination
Fish configuration| "~/.config/fish/Zertalv3.fish"
Logo| "~/.config/fish/assets/logo.png"
Saved username| "~/.config/fish/zertal_name"
Bash backup| "~/.bashrc.backup.*"

Notes

«[!TIP]
Keep "assets/logo.png" in the repository. The installer expects this exact file path and filename.»

«[!WARNING]
Do not rename "ZertalV3.sh", "Zertalv3.fish", or "assets/logo.png" unless you also update the related references.»

«[!CAUTION]
The installer modifies ".bashrc" to configure automatic startup. It creates a backup before making changes.»

- The installer does not install packages.
- Existing unrelated configuration and files are preserved.
- Previous V3 startup blocks are replaced by the installer.
- CMatrix and Chafa should be installed before running the environment.
- Telegram is not required.

Project language composition

The repository contains one Bash installer and one Fish configuration source file.

pie showData
    title Source files by language
    "Bash" : 50
    "Fish" : 50

«[!NOTE]
The chart represents the count of the two main source files (one Bash file and one Fish file). It is not a measurement of source-code lines or GitHub Linguist statistics.»

Project information

Field| Details
Project| ZERTAL TERMINAL
Version| V3.2.0
Generation| V3
Release year| 2026
Platform| Termux / Android
Main shell| Fish
Installer| Bash
Matrix theme| Red
Developer| AHURA

---

<p align="center">
  <strong>AHURA · ZERTAL</strong><br>
  <sub>You see the name, not the story.</sub>
</p>
