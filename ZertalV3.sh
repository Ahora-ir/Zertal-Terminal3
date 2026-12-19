#!/data/data/com.termux/files/usr/bin/bash

set -eu

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FISH_SOURCE="$ROOT/Zertalv3.fish"
LOGO_SOURCE="$ROOT/assets/logo.png"

CONFIG_DIR="$HOME/.config/fish"
BASHRC="$HOME/.bashrc"

echo "=============================================="
echo "       ZERTAL TERMINAL V3 INSTALLER"
echo "=============================================="

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# CHECK REQUIRED FILES
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

if [ ! -f "$FISH_SOURCE" ] || [ ! -f "$LOGO_SOURCE" ]; then
    echo "[ERROR] Required project files are missing."
    exit 1
fi

if [ ! -x "$PREFIX/bin/fish" ]; then
    echo "[ERROR] Fish shell is not installed."
    exit 1
fi

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# INSTALL CONFIGURATION AND LOGO
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

mkdir -p "$CONFIG_DIR/assets"

cp "$FISH_SOURCE" "$CONFIG_DIR/Zertalv3.fish"
cp "$LOGO_SOURCE" "$CONFIG_DIR/assets/logo.png"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# BACKUP BASH CONFIGURATION
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

touch "$BASHRC"

BACKUP="$BASHRC.backup.$(date +%Y%m%d-%H%M%S)"
cp "$BASHRC" "$BACKUP"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# REMOVE ALL PREVIOUS ZERTAL STARTUP BLOCKS
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

TEMP_CLEAN="$(mktemp)"
TEMP_FINAL="$(mktemp)"

trap 'rm -f "$TEMP_CLEAN" "$TEMP_FINAL"' EXIT

awk '
/^# >>> ZERTAL TERMINAL V[234] AUTO START >>>$/ {
    marked=1
    next
}

/^# <<< ZERTAL TERMINAL V[234] AUTO START <<<$ {
    marked=0
    next
}

marked {
    next
}

/^# ZERTAL_TERMINAL2_AUTO_START$/ {
    legacy=1
    next
}

legacy {
    if ($0 ~ /^[[:space:]]*fi[[:space:]]*$/) {
        legacy=0
    }
    next
}

{
    print
}
' "$BASHRC" > "$TEMP_CLEAN"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# ACTIVATE ONLY V3
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

cat > "$TEMP_FINAL" <<'BLOCK'
# >>> ZERTAL TERMINAL V3 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V3_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    export ZERTAL_V3_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv3.fish'"
fi
# <<< ZERTAL TERMINAL V3 AUTO START <<<

BLOCK

cat "$TEMP_CLEAN" >> "$TEMP_FINAL"

mv "$TEMP_FINAL" "$BASHRC"

echo
echo "=============================================="
echo "       ZERTAL TERMINAL V3.2.0 READY"
echo "=============================================="
echo "[OK] Fish configuration installed."
echo "[OK] Logo installed."
echo "[OK] V2 startup removed."
echo "[OK] V3/V4 previous startup removed."
echo "[OK] V3 startup priority configured."
echo "[OK] Existing configuration backed up."
echo
echo "[INFO] Backup: $BACKUP"
echo "[INFO] No packages installed."
echo "[INFO] No old themes or tools deleted."
echo
echo "Restart Termux to launch ZERTAL V3."
