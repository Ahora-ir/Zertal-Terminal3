#!/data/data/com.termux/files/usr/bin/bash

set -eu

# ==================================================
# ZERTAL TERMINAL V3 INSTALLER
# VERSION: 3.2.0
# AUTHOR: AHURA
# ==================================================

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FISH_SOURCE="$PROJECT_DIR/Zertalv3.fish"
LOGO_SOURCE="$PROJECT_DIR/assets/logo.png"
CONFIG_DIR="$HOME/.config/fish"
ASSET_DIR="$CONFIG_DIR/assets"
FISH_TARGET="$CONFIG_DIR/Zertalv3.fish"
LOGO_TARGET="$ASSET_DIR/logo.png"
BASHRC="$HOME/.bashrc"

printf '%s\n' '==============================================' '       ZERTAL TERMINAL V3 INSTALLER' '=============================================='

# Check required project files and Fish.
if [ ! -f "$FISH_SOURCE" ]; then
    echo "[ERROR] Zertalv3.fish not found: $FISH_SOURCE"
    exit 1
fi

if [ ! -f "$LOGO_SOURCE" ]; then
    echo "[ERROR] assets/logo.png not found: $LOGO_SOURCE"
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    echo "[ERROR] Fish is not installed. No packages were installed."
    exit 1
fi

if ! fish -n "$FISH_SOURCE"; then
    echo "[ERROR] Fish syntax validation failed."
    exit 1
fi

# Back up .bashrc before changing it.
touch "$BASHRC"
BACKUP="$BASHRC.backup.$(date +%Y%m%d-%H%M%S).$$"
cp "$BASHRC" "$BACKUP"
echo "[BACKUP] $BACKUP"

# Install V3 Fish configuration and logo.
mkdir -p "$ASSET_DIR"
cp "$FISH_SOURCE" "$FISH_TARGET"
cp "$LOGO_SOURCE" "$LOGO_TARGET"
echo "[OK] Fish configuration installed."
echo "[OK] Logo installed."

TEMP_CLEAN="$(mktemp)"
TEMP_FINAL="$(mktemp)"
cleanup() {
    rm -f "$TEMP_CLEAN" "$TEMP_FINAL"
}
trap cleanup EXIT HUP INT TERM

# Remove managed V2/V3/V4 startup blocks and the older unmarked V2 block.
# Conditions are deliberately kept on single lines for Android awk compatibility.
if ! awk '
{
    if ($0 == "# >>> ZERTAL TERMINAL V2 AUTO START >>>" || $0 == "# >>> ZERTAL TERMINAL V3 AUTO START >>>" || $0 == "# >>> ZERTAL TERMINAL V4 AUTO START >>>") {
        managed = 1
        next
    }

    if ($0 == "# <<< ZERTAL TERMINAL V2 AUTO START <<<" || $0 == "# <<< ZERTAL TERMINAL V3 AUTO START <<<" || $0 == "# <<< ZERTAL TERMINAL V4 AUTO START <<<") {
        managed = 0
        next
    }

    if (managed == 1) {
        next
    }

    if ($0 == "# ZERTAL_TERMINAL2_AUTO_START") {
        legacy = 1
        next
    }

    if (legacy == 1) {
        if ($0 ~ /^[[:space:]]*fi[[:space:]]*$/) {
            legacy = 0
        }
        next
    }

    print
}
' "$BASHRC" > "$TEMP_CLEAN"; then
    echo "[ERROR] Could not clean previous startup entries. .bashrc was not replaced."
    exit 1
fi

# Add V3 as the only active Zertal startup.
cat "$TEMP_CLEAN" > "$TEMP_FINAL"
cat >> "$TEMP_FINAL" <<'BLOCK'

# >>> ZERTAL TERMINAL V3 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V3_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    export ZERTAL_V3_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv3.fish'"
fi
# <<< ZERTAL TERMINAL V3 AUTO START <<<
BLOCK

mv "$TEMP_FINAL" "$BASHRC"

printf '\n%s\n' '==============================================' '       ZERTAL TERMINAL V3.2.0 READY' '=============================================='
echo "[OK] V2 startup removed."
echo "[OK] Previous V3/V4 startup entries removed."
echo "[OK] V3 is now the only active Zertal startup."
echo "[INFO] Backup: $BACKUP"
echo "[INFO] No packages installed or downloaded."
echo "[INFO] No old themes or tools deleted."
echo
echo "Restart Termux to launch ZERTAL V3."
