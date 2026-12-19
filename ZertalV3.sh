
#!/data/data/com.termux/files/usr/bin/bash

set -eu

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FISH_SOURCE="$ROOT/Zertalv3.fish"
LOGO_SOURCE="$ROOT/assets/logo.png"

CONFIG_DIR="$HOME/.config/fish"
BASHRC="$HOME/.bashrc"

START_MARK="# >>> ZERTAL TERMINAL V3 AUTO START >>>"
END_MARK="# <<< ZERTAL TERMINAL V3 AUTO START <<<"

echo "=============================================="
echo "       ZERTAL TERMINAL V3 INSTALLER"
echo "=============================================="

# Check source files
if [ ! -f "$FISH_SOURCE" ] || [ ! -f "$LOGO_SOURCE" ]; then
    echo "[ERROR] Required project files are missing."
    exit 1
fi

# Install ZERTAL files
mkdir -p "$CONFIG_DIR/assets"

cp "$FISH_SOURCE" "$CONFIG_DIR/Zertalv3.fish"
cp "$LOGO_SOURCE" "$CONFIG_DIR/assets/logo.png"

# Backup existing Bash configuration
touch "$BASHRC"

BACKUP="$BASHRC.backup.$(date +%Y%m%d-%H%M%S)"
cp "$BASHRC" "$BACKUP"

TEMP_FILE="$(mktemp)"

# Remove only a previous ZERTAL V3 managed block
awk -v start="$START_MARK" -v finish="$END_MARK" '
$0 == start { skip=1; next }
$0 == finish { skip=0; next }
!skip { print }
' "$BASHRC" > "$TEMP_FILE"

# Put ZERTAL V3 at the very beginning
{
cat <<'BLOCK'
# >>> ZERTAL TERMINAL V3 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V3_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    ZERTAL_V3_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv3.fish'"
fi
# <<< ZERTAL TERMINAL V3 AUTO START <<<
BLOCK

cat "$TEMP_FILE"
} > "$BASHRC"

rm -f "$TEMP_FILE"

echo
echo "=============================================="
echo "       ZERTAL TERMINAL V3.2.0 READY"
echo "=============================================="
echo "[OK] Fish configuration installed."
echo "[OK] Logo installed."
echo "[OK] Previous startup flow bypassed."
echo "[OK] V3 startup priority configured."
echo "[OK] Existing configuration backed up."
echo
echo "[INFO] Backup: $BACKUP"
echo "[INFO] No packages installed."
echo "[INFO] No old themes or tools deleted."
echo
echo "Restart Termux to launch ZERTAL V3."
