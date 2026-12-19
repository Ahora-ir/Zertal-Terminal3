#!/data/data/com.termux/files/usr/bin/bash
set -eu

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FISH_SOURCE="$ROOT/Zertalv3.fish"
LOGO_SOURCE="$ROOT/assets/logo.png"

if [ ! -f "$FISH_SOURCE" ]; then
    echo "[ERROR] Zertalv3.fish not found."
    exit 1
fi

if [ ! -f "$LOGO_SOURCE" ]; then
    echo "[ERROR] assets/logo.png not found."
    exit 1
fi

mkdir -p "$HOME/.config/fish/assets"

cp "$FISH_SOURCE" "$HOME/.config/fish/Zertalv3.fish"
cp "$LOGO_SOURCE" "$HOME/.config/fish/assets/logo.png"

echo
echo "============================================================"
echo "             ZERTAL TERMINAL V3.2.0 COPIED"
echo "============================================================"

echo "Fish source: $HOME/.config/fish/Zertalv3.fish"
echo "Logo:        $HOME/.config/fish/assets/logo.png"

echo
echo "[INFO] No packages were installed or downloaded."
echo "[INFO] Enable auto-start with the README instructions."
echo
