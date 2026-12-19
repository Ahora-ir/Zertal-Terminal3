#!/data/data/com.termux/files/usr/bin/bash

set -eu

# ==================================================
# ZERTAL TERMINAL V3 INSTALLER
# VERSION 3.2.0
# AUTHOR: AHURA
# ==================================================

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

FISH_SOURCE="$PROJECT_DIR/Zertalv3.fish"
LOGO_SOURCE="$PROJECT_DIR/assets/logo.png"

CONFIG_DIR="$HOME/.config/fish"
ASSET_DIR="$CONFIG_DIR/assets"

FISH_TARGET="$CONFIG_DIR/Zertalv3.fish"
LOGO_TARGET="$ASSET_DIR/logo.png"

BASHRC="$HOME/.bashrc"

echo "=============================================="
echo "       ZERTAL TERMINAL V3 INSTALLER"
echo "=============================================="

# ---------------- CHECK FILES ----------------

if [ ! -f "$FISH_SOURCE" ]; then
    echo "[ERROR] Zertalv3.fish not found."
    exit 1
fi

if [ ! -f "$LOGO_SOURCE" ]; then
    echo "[ERROR] assets/logo.png not found."
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    echo "[ERROR] Fish is not installed."
    exit 1
fi

# ---------------- VALIDATE FISH ----------------

if ! fish -n "$FISH_SOURCE"; then
    echo "[ERROR] Fish syntax validation failed."
    exit 1
fi

# ---------------- BACKUP ----------------

touch "$BASHRC"

BACKUP="$BASHRC.backup.$(date +%Y%m%d-%H%M%S)"
cp "$BASHRC" "$BACKUP"

echo "[BACKUP] $BACKUP"

# ---------------- INSTALL FILES ----------------

mkdir -p "$ASSET_DIR"

cp "$FISH_SOURCE" "$FISH_TARGET"
cp "$LOGO_SOURCE" "$LOGO_TARGET"

echo "[OK] Fish configuration installed."
echo "[OK] Logo installed."

# ---------------- TEMP FILES ----------------

TEMP_CLEAN="$(mktemp)"
TEMP_FINAL="$(mktemp)"

cleanup() {
    rm -f "$TEMP_CLEAN" "$TEMP_FINAL"
}

trap cleanup EXIT

# ---------------- REMOVE OLD STARTUPS ----------------

awk '
{
    if (
        $0 == "# >>> ZERTAL TERMINAL V2 AUTO START >>>" ||
        $0 == "# >>> ZERTAL TERMINAL V3 AUTO START >>>" ||
        $0 == "# >>> ZERTAL TERMINAL V4 AUTO START >>>"
    ) {
        managed = 1
        next
    }

    if (
        $0 == "# <<< ZERTAL TERMINAL V2 AUTO START <<<" ||
        $0 == "# <<< ZERTAL TERMINAL V3 AUTO START <<<" ||
        $0 == "# <<< ZERTAL TERMINAL V4 AUTO START <<<"
    ) {
        managed = 0
        next
    }

    if (managed) {
        next
    }

    if ($0 == "# ZERTAL_TERMINAL2_AUTO_START") {
        legacy = 1
        next
    }

    if (legacy) {
        if ($0 == "fi" || $0 == "  fi") {
            legacy = 0
        }
        next
    }

    print
}
' "$BASHRC" > "$TEMP_CLEAN"

if [ $? -ne 0 ]; then
    echo "[ERROR] Startup cleanup failed."
    exit 1
fi

# ---------------- ACTIVATE V3 ONLY ----------------

cat "$TEMP_CLEAN" > "$TEMP_FINAL"

cat >> "$TEMP_FINAL" <<'BLOCK'

# >>> ZERTAL TERMINAL V3 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V3_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    export ZERTAL_V3_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv3.fish'"
fi
# <<< ZERTAL TERMINAL V3 AUTO START <<<
BLOCK

# ---------------- APPLY ----------------

mv "$TEMP_FINAL" "$BASHRC"

echo
echo "=============================================="
echo "       ZERTAL TERMINAL V3.2.0 READY"
echo "=============================================="
echo "[OK] Fish configuration installed."
echo "[OK] Logo installed."
echo "[OK] V2 startup removed."
echo "[OK] V3 startup configured."
echo "[OK] V4 startup removed."
echo "[OK] Previous startup flow replaced."
echo
echo "[INFO] Backup: $BACKUP"
echo "[INFO] No packages installed."
echo "[INFO] No old themes or tools deleted."
echo
echo "Restart Termux to launch ZERTAL V3."
