::: {align="center"}
# ⚡ ZERTAL TERMINAL V3

`<img src="assets/logo.png" width="220" alt="Zertal Terminal Logo">`{=html}

**A Custom Terminal Environment for Termux**

![Version](https://img.shields.io/badge/VERSION-3.2.0-red?style=for-the-badge)
![Release](https://img.shields.io/badge/RELEASE-2026-red?style=for-the-badge)
![Platform](https://img.shields.io/badge/PLATFORM-ANDROID-red?style=for-the-badge)
![Terminal](https://img.shields.io/badge/TERMINAL-TERMUX-red?style=for-the-badge)
![Shell](https://img.shields.io/badge/SHELL-FISH-red?style=for-the-badge)
![Matrix](https://img.shields.io/badge/MATRIX-RED-red?style=for-the-badge)
![Status](https://img.shields.io/badge/STATUS-STABLE-success?style=for-the-badge)

**Minimal Setup · Red Matrix · Custom Fish Environment**
:::

------------------------------------------------------------------------

## ✦ ABOUT

**ZERTAL TERMINAL V3** is a customized terminal environment designed for
**Termux on Android**.

It combines a Fish shell interface, a red Matrix effect, system
information, battery and storage indicators, and a custom visual
identity.

Built to provide a clean, practical, and distinctive terminal
experience.

## ✦ FEATURES

-   🔴 Red Matrix terminal effect
-   ⚡ Custom Fish shell environment
-   🖼️ Custom logo rendered with Chafa
-   🔋 Battery status indicator
-   💾 Storage status indicator
-   📱 Android device information
-   🖥️ Custom terminal prompt
-   🚀 Automatic startup configuration

## ✦ REQUIREMENTS

  Component        Requirement
  ---------------- ---------------------
  Platform         Android
  Terminal         Termux
  Shell            Fish
  Installer        Bash
  Matrix Effect    CMatrix
  Image Renderer   Chafa
  Utilities        Coreutils, Gawk
  Git              Repository download

Package versions depend on the latest versions available in the Termux
repositories.

## ✦ INSTALLATION

**1. Install required packages**

``` bash
pkg update
pkg install git fish cmatrix chafa coreutils gawk
```

**2. Download the project**

``` bash
git clone https://github.com/Ahora-ir/Zertal-Terminal3.git
```

**3. Enter the project directory**

``` bash
cd Zertal-Terminal3
```

**4. Run the installer**

``` bash
bash ZertalV3.sh
```

Installation is complete.

## ✦ PROJECT STRUCTURE

``` text
Zertal-Terminal3/
│
├── assets/
│   └── logo.png
│
├── ZertalV3.sh
├── Zertalv3.fish
└── README.md
```

## ✦ VERSION INFORMATION

  Property       Value
  -------------- -----------------
  Project        ZERTAL TERMINAL
  Version        3.2.0
  Generation     V3
  Release Year   2026
  Platform       Android
  Environment    Termux
  Main Shell     Fish
  Installer      Bash
  Matrix Theme   Red
  Status         Stable

## ✦ NOTES

-   Install the required packages before running the installer.
-   The installer does not install or download packages.
-   Startup configuration is handled by the installer.
-   Existing unrelated Termux files and configurations are preserved.
-   Telegram is not required to run this project.

------------------------------------------------------------------------

::: {align="center"}
**ZERTAL TERMINAL V3**

`You see the terminal, not the story.`

**© 2026 ZERTAL**
:::
