# ZERTAL TERMINAL V3.2.0 | AHURA | Fish

set -g ZERTAL_WHITE (set_color --bold white)
set -g ZERTAL_RED (set_color --bold red)
set -g ZERTAL_RESET (set_color normal)

function zertal_typewriter
    for char in (string split '' -- "$argv")
        printf '%s' "$char"
        sleep 0.018
    end
    printf '\n'
end

function zertal_bar
    set -l value "$argv[1]"
    if not string match -rq '^[0-9]+$' -- "$value"
        printf 'N/A'
        return
    end

    set -l width 16
    set -l filled (math "round($value * $width / 100)")
    set -l empty (math "$width - $filled")

    test $filled -lt 0; and set filled 0
    test $filled -gt $width; and set filled $width
    test $empty -lt 0; and set empty 0

    set_color --bold red
    printf '%s' (string repeat -n $filled '▰')
    set_color brblack
    printf '%s' (string repeat -n $empty '▱')
    set_color normal
    printf ' %s%%' "$value"
end

function zertal_matrix
    if type -q cmatrix
        cmatrix -C red -b -u 2 -s
        printf '\n'
        read -P "Press Enter to continue..."
    end
end

function zertal_first_run
    set -l name_file "$HOME/.config/fish/zertal_name"

    if not test -f "$name_file"
        clear
        set_color --bold red
        zertal_typewriter 'WELCOME TO ZERTAL TERMINAL V3'
        set_color normal

        read -P 'Enter your name: ' user_name
        test -n "$user_name"; or set user_name 'AHURA'

        mkdir -p "$HOME/.config/fish"
        printf '%s\n' "$user_name" > "$name_file"

        zertal_typewriter 'Configuration completed.'
        sleep 1
    end
end

function zertal_metric_pair
    # ONLY TWO BARS: BATTERY + STORAGE

    set -l battery 'N/A'
    set -l battery_file '/sys/class/power_supply/battery/capacity'

    if test -r "$battery_file"
        set battery (string trim (cat "$battery_file" 2>/dev/null))
    end

    set -l storage 'N/A'
    set -l disk_row (df -k "$HOME" 2>/dev/null | tail -n 1)

    if test -n "$disk_row"
        set storage (echo "$disk_row" | awk '{gsub(/%/,"",$5); print $5}')
    end

    printf 'BATTERY '
    zertal_bar "$battery"

    printf '     STORAGE '
    zertal_bar "$storage"
    printf '\n'

    if test -n "$disk_row"
        set -l total_kb (echo "$disk_row" | awk '{print $2}')
        set -l used_kb (echo "$disk_row" | awk '{print $3}')
        set -l free_kb (echo "$disk_row" | awk '{print $4}')

        if string match -rq '^[0-9]+$' -- "$total_kb"
            set -l total_gb (math "round($total_kb / 1048576 * 10) / 10")
            set -l used_gb (math "round($used_kb / 1048576 * 10) / 10")
            set -l free_gb (math "round($free_kb / 1048576 * 10) / 10")

            printf 'STORAGE USED: %s GB | FREE: %s GB | TOTAL: %s GB\n' "$used_gb" "$free_gb" "$total_gb"
        end
    end
end

function zertal_get_info
    set -l username 'USER'
    set -l name_file "$HOME/.config/fish/zertal_name"

    test -f "$name_file"; and set username (string trim (cat "$name_file"))

    set -l manufacturer (getprop ro.product.manufacturer 2>/dev/null)
    set -l model (getprop ro.product.model 2>/dev/null)
    set -l android (getprop ro.build.version.release 2>/dev/null)

    test -n "$manufacturer"; or set manufacturer 'Unknown'
    test -n "$model"; or set model 'Unknown'
    test -n "$android"; or set android 'Unknown'

    printf 'ZERTAL TERMINAL | V3.2.0\n'
    printf 'AHURA / ZERTAL\n'
    printf '────────────────────────────────\n'
    printf 'USER    : %s\n' "$username"
    printf 'DEVICE  : %s %s\n' "$manufacturer" "$model"
    printf 'ANDROID : %s\n' "$android"
    printf 'ARCH    : %s\n' (uname -m)
    printf 'KERNEL  : %s\n' (uname -r)
    printf '────────────────────────────────\n'

    zertal_metric_pair
end

function zertal_show_banner
    set -l logo "$HOME/.config/fish/assets/logo.png"

    if not test -f "$logo"
        set_color --bold red
        printf '[ERROR] Logo not found: %s\n' "$logo"
        set_color normal
        return
    end

    if type -q chafa
        set -l logo_tmp (mktemp)
        set -l info_tmp (mktemp)

        chafa --colors=full --size=30x20 "$logo" > "$logo_tmp" 2>/dev/null
        zertal_get_info > "$info_tmp"

        printf '\n'
        paste -d ' ' "$logo_tmp" "$info_tmp"

        rm -f "$logo_tmp" "$info_tmp"
    else
        zertal_get_info
        printf '\n[INFO] chafa is not available; logo preview skipped.\n'
    end
end

function fish_greeting
    clear
    zertal_matrix
    clear
    zertal_first_run
    clear
    zertal_show_banner
    printf '\n'
end

function fish_prompt
    set -l now (date '+%H:%M:%S')
    set -l current_path (prompt_pwd)

    printf '\n\n'
    printf '%s┌──(Zertal)-[%s%s%s]\n' "$ZERTAL_WHITE" "$ZERTAL_RED" "$current_path" "$ZERTAL_WHITE"
    printf '%s├──[%s]\n' "$ZERTAL_WHITE" "$now"
    printf '%s└─> %s' "$ZERTAL_WHITE" "$ZERTAL_RESET"
end
