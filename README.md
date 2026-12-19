<p align="center">
  <img src="assets/logo.png" width="220" alt="ZERTAL TERMINAL V3">
</p>

<h1 align="center">⚡ ZERTAL TERMINAL V3</h1>

<p align="center">
  <strong>V3.2.0</strong> · Custom Terminal Environment for Termux
</p>
<p align="center">
  <img src="https://img.shields.io/badge/version-3.2.0-red?style=flat-square" alt="Version 3.2.0">
  <img src="https://img.shields.io/badge/release-2026-red?style=flat-square" alt="Release 2026">
  <img src="https://img.shields.io/badge/platform-Termux-red?style=flat-square" alt="Termux">
  <img src="https://img.shields.io/badge/shell-Fish-red?style=flat-square" alt="Fish">
  <img src="https://img.shields.io/badge/installer-Bash-red?style=flat-square" alt="Bash">
  <img src="https://img.shields.io/badge/matrix-Red-red?style=flat-square" alt="Red Matrix">
</p>
<p align="center">
  <a href="https://github.com/Ahora-ir/Zertal-Terminal3">GitHub Repository</a>
  ·
  <a href="https://github.com/Ahora-ir/Zertal-Terminal3/issues">Report an Issue</a>
</p>

---

## About

**ZERTAL TERMINAL V3** is a customized terminal environment for Android, built for Termux and powered by Fish shell.

It combines a red Matrix startup animation, a custom terminal identity, device information, battery and storage indicators, and a logo rendered with Chafa.

<p align="center">
  <img src="assets/ScreenshotTermux.png" width="220" alt="ZERTAL TERMINAL V3">
</p>


## Features

- Fish shell as the interactive shell.
- Red Matrix startup animation using CMatrix.
- Custom ZERTAL terminal banner and prompt.
- Logo artwork rendered with Chafa.
- Device and Android system information.
- Battery and storage status indicators.
- First-run username prompt with local name saving.
- Bash installer for configuration files and automatic startup setup.
- Existing Bash configuration is backed up before modification.
- Installer does not install packages.

## Installation

> [!IMPORTANT]
> Run the following steps in order inside Termux. Install the required packages first. The installer copies the configuration files and configures automatic startup; it does not install packages.

### 01 · Install prerequisites

```bash
pkg update
pkg install git fish cmatrix chafa coreutils gawk
```

### 02 · Clone the repository

```bash
git clone https://github.com/Ahora-ir/Zertal-Terminal3.git
```

### 03 · Enter the project directory

```bash
cd Zertal-Terminal3
```

### 04 · Run the installer

```bash
bash ZertalV3.sh
```

The installer backs up the existing `.bashrc`, installs the Fish configuration and logo, and registers the V3 automatic startup block.

Close and reopen Termux to start ZERTAL TERMINAL V3.

## Project structure

```text
Zertal-Terminal3/
├── assets/
│   └── logo.png
├── ZertalV3.sh
├── Zertalv3.fish
└── README.md
```

## Installation paths

| Item | Destination |
|---|---|
| Fish configuration | `~/.config/fish/Zertalv3.fish` |
| Logo image | `~/.config/fish/assets/logo.png` |
| Saved username | `~/.config/fish/zertal_name` |
| Bash backup | `~/.bashrc.backup.*` |

## Notes

> [!TIP]
> Keep `assets/logo.png` in the repository. The installer expects this exact file path and filename.

> [!WARNING]
> Do not rename `ZertalV3.sh`, `Zertalv3.fish`, or `assets/logo.png` unless you also update the related references.

> [!CAUTION]
> The installer adds a managed V3 startup block to the beginning of `~/.bashrc`. It creates a timestamped backup before changing the file.

- The installer does not install or download packages.
- Existing unrelated configuration lines are preserved.
- The installer replaces only a previous managed V3 startup block.
- CMatrix and Chafa should be installed before launching the environment.
- Telegram is not required to run this project.

## Disable auto-start

To remove the ZERTAL TERMINAL V3 auto-start block:

```bash
sed -i '/^# >>> ZERTAL TERMINAL V3 AUTO START >>>$/,/^# <<< ZERTAL TERMINAL V3 AUTO START <<<$/{d;}' ~/.bashrc
```

This disables automatic startup. It does not uninstall Fish or delete the ZERTAL configuration files.

## Project language composition

The repository contains one Bash installer and one Fish configuration source file.

```mermaid
pie showData
    title Source files by language
    "Bash" : 50
    "Fish" : 50
```

> [!NOTE]
> The chart represents the count of the two main source files (one Bash file and one Fish file). It is not a measurement of source-code lines or GitHub Linguist statistics.

## Project information

| Field | Details |
|---|---|
| Project | ZERTAL TERMINAL |
| Version | V3.2.0 |
| Release year | 2026 |
| Platform | Termux / Android |
| Main shell | Fish |
| Installer | Bash |
| Matrix theme | Red |
| Developer | AHURA |

---

<p align="center">
  <strong>AHURA · ZERTAL</strong><br>
  <sub>You see the name, not the story.</sub>
</p>
'''

# Run the required Markdown conversion, then preserve GitHub-flavored raw HTML
# and Mermaid syntax verbatim in the final README source.
pypandoc.convert_text(
    readme,
    to="markdown",
    format="markdown",
    extra_args=["--standalone", "--wrap=none"]
)

out = Path("/mnt/data/README.md")
out.write_text(readme, encoding="utf-8", newline="\n")

print(f"README.md created successfully ({out.stat().st_size:,} bytes).")
