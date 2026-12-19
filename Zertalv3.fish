
# ==========================================================
# ZERTAL TERMINAL V3.2.1
# AHURA | ENHANCED RED EDITION
# ==========================================================

# -------------------- COLORS --------------------

set -g Z_RED (set_color --bold red)
set -g Z_WHITE (set_color --bold white)
set -g Z_DIM (set_color brblack)
set -g Z_RESET (set_color normal)

# -------------------- MATRIX --------------------

function zertal_matrix
    if type -q cmatrix
        cmatrix -C red -b -u 2 -s
        printf '\n'
        read -P "Press Enter to continue..."
    end
end

# -------------------- FIRST RUN --------------------

function zertal_first_run
    set -l name_file "$HOME/.config/fish/zertal_name"

    if not test -f "$name_file"
        clear
        set_color --bold red
        echo 'WELCOME TO ZERTAL TERMINAL V3'
        set_color normal

        read -P 'Enter your name: ' user_name
        test -n "$user_name"; or set user_name AHURA

        mkdir -p "$HOME/.config/fish"
        printf '%s\n' "$user_name" > "$name_file"
    end
end

# -------------------- BATTERY --------------------

function zertal_get_battery

    # Try Termux:API if already available
    if type -q termux-battery-status
        set -l result (termux-battery-status 2>/dev/null | python -c '
import sys,json
try:
 print(json.load(sys.stdin).get("percentage",""))
except:
 pass
' 2>/dev/null)

        if string match -rq '^[0-9]+$' -- "$result"
            echo "$result"
            return
        end
    end

    # Search available Android power supply paths
    for battery_file in /sys/class/power_supply/*/capacity
        if test -r "$battery_file"
            set -l value (string trim (cat "$battery_file" 2>/dev/null))

            if string match -rq '^[0-9]+$' -- "$value"
                echo "$value"
                return
            end
        end
    end

    echo "--"
end

# -------------------- STORAGE --------------------

function zertal_get_storage
    df -Pk "$HOME" 2>/dev/null | awk '
        NR == 2 {
            gsub(/%/, "", $5)
            print $5, $2, $3, $4
            exit
        }
    '
end

# -------------------- RAM --------------------

function zertal_get_ram
    free -m 2>/dev/null | awk '
        /^Mem:/ {
            total=$2
            used=$3
            available=$7

            if (total > 0) {
                percent=int((used * 100 / total) + 0.5)
                printf "%d %d %d %d\n",
                    percent, total, used, available
            }
            exit
        }
    '
end

# -------------------- PROGRESS BAR --------------------

function zertal_bar
    set -l value "$argv[1]"
    set -l width 24

    if not string match -rq '^[0-9]+$' -- "$value"
        set_color brblack
        printf '%s' (string repeat -n $width '━')
        set_color normal
        printf '  --'
        return
    end

    test "$value" -lt 0; and set value 0
    test "$value" -gt 100; and set value 100

    set -l filled (math "round($value * $width / 100)")
    set -l empty (math "$width - $filled")

    set_color --bold red
    printf '%s' (string repeat -n $filled '━')

    set_color brblack
    printf '%s' (string repeat -n $empty '━')

    set_color --bold white
    printf '  %s%%' "$value"

    set_color normal
end

# -------------------- SYSTEM MONITOR --------------------

function zertal_metric_pair

    set -l battery (zertal_get_battery)

    # IMPORTANT: split command output into separate values
    set -l disk_values (string split ' ' -- (string trim (zertal_get_storage)))
    set -l ram_values (string split ' ' -- (string trim (zertal_get_ram)))

    set -l storage 0
    set -l storage_free 0
    set -l total 0
    set -l used 0
    set -l free 0

    if test (count $disk_values) -ge 4
        set storage "$disk_values[1]"
        set storage_free (math "100 - $storage")

        set total (math "round($disk_values[2] / 1048576 * 10) / 10")
        set used (math "round($disk_values[3] / 1048576 * 10) / 10")
        set free (math "round($disk_values[4] / 1048576 * 10) / 10")
    end

    set -l ram_percent 0
    set -l ram_total 0
    set -l ram_used 0
    set -l ram_available 0

    if test (count $ram_values) -ge 4
        set ram_percent "$ram_values[1]"
        set ram_total "$ram_values[2]"
        set ram_used "$ram_values[3]"
        set ram_available "$ram_values[4]"
    end

    # MONITOR PANEL
    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    set_color --bold white
    printf '                 SYSTEM MONITOR\n'

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    set_color white
    printf 'BATTERY       : '
    zertal_bar "$battery"
    printf '\n'

    set_color white
    printf 'STORAGE USED  : '
    zertal_bar "$storage"
    printf '\n'

    set_color white
    printf 'STORAGE FREE  : '
    zertal_bar "$storage_free"
    printf '\n'

    set_color white
    printf 'RAM USAGE     : '
    zertal_bar "$ram_percent"
    printf '\n'

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    set_color white
    printf 'DISK USED     : %s GB\n' "$used"
    printf 'DISK FREE     : %s GB\n' "$free"
    printf 'DISK TOTAL    : %s GB\n' "$total"

    printf 'RAM USED      : %s MB\n' "$ram_used"
    printf 'RAM AVAILABLE : %s MB\n' "$ram_available"
    printf 'RAM TOTAL     : %s MB\n' "$ram_total"

    set_color normal
end

# -------------------- DEVICE INFORMATION --------------------

function zertal_get_info

    set -l username AHURA
    set -l name_file "$HOME/.config/fish/zertal_name"

    if test -f "$name_file"
        set -l saved_name (string trim (cat "$name_file"))
        test -n "$saved_name"; and set username "$saved_name"
    end

    set -l manufacturer (getprop ro.product.manufacturer 2>/dev/null)
    set -l model (getprop ro.product.model 2>/dev/null)
    set -l android (getprop ro.build.version.release 2>/dev/null)

    test -n "$manufacturer"; or set manufacturer Unknown
    test -n "$model"; or set model Unknown
    test -n "$android"; or set android Unknown

    set -l today (date '+%Y-%m-%d')
    set -l now (date '+%H:%M:%S')

    set_color --bold red
    printf 'ZERTAL TERMINAL | V3.2.1\n'

    set_color --bold white
    printf 'AHURA / ZERTAL\n'

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    set_color white
    printf 'USER         : '

    set_color --bold red
    printf '%s\n' "$username"

    set_color white
    printf 'DEVICE       : %s %s\n' "$manufacturer" "$model"
    printf 'ANDROID      : %s\n' "$android"
    printf 'ARCHITECTURE : %s\n' (uname -m)
    printf 'KERNEL       : %s\n' (uname -r)
    printf 'PLATFORM     : TERMUX / ANDROID\n'
    printf 'SHELL        : FISH\n'
    printf 'DATE         : %s\n' "$today"

    printf 'TIME         : '
    set_color --bold red
    printf '%s\n' "$now"

    zertal_metric_pair

    set_color --bold red
    printf '          AHURA | ZERTAL TERMINAL\n'

    set_color normal
end

# -------------------- LOGO + PANEL --------------------

function zertal_show_banner

    set -l logo "$HOME/.config/fish/assets/logo.png"

    if not test -f "$logo"
        set_color red
        printf '[ERROR] Logo not found: %s\n' "$logo"
        set_color normal
        return
    end

    if type -q chafa

        set -l logo_tmp (mktemp)
        set -l info_tmp (mktemp)

        chafa --colors=full --size=38x26 "$logo" > "$logo_tmp" 2>/dev/null

        zertal_get_info > "$info_tmp"

        printf '\n'
        paste -d ' ' "$logo_tmp" "$info_tmp"

        rm -f "$logo_tmp" "$info_tmp"

    else
        zertal_get_info
    end
end

# -------------------- STARTUP --------------------

function fish_greeting
    clear
    zertal_matrix
    clear
    zertal_first_run
    clear
    zertal_show_banner
    printf '\n'
end

# -------------------- CUSTOM PROMPT --------------------

function fish_prompt

    set -l now (date '+%H:%M:%S')
    set -l current_path (prompt_pwd)

    printf '\n\n'

    set_color --bold white
    printf '┌──(Zertal)-['

    set_color --bold red
    printf '%s' "$current_path"

    set_color --bold white
    printf ']\n├──['

    printf '%s' "$now"

    printf ']\n└─> '

    set_color normal
end
