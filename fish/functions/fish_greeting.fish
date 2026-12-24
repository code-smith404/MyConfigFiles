function fish_greeting --description 'Dusk welcome banner'
    # Disable with: set -U dusk_greeting 0  (or false / off / no)
    if set -q dusk_greeting; and string match -qir '^(0|false|off|no)$' -- "$dusk_greeting"
        return
    end

    set -l c_bright ba9bff
    set -l c_accent 8a5cf0
    set -l c_deep 563a96
    set -l c_border 382759
    set -l c_text e6dee5
    set -l c_dim 8c7d8f
    set -l c_faint 615362
    set -l c_green 9ec0a3
    set -l c_cyan 7fb0c5
    set -l c_yellow deb182
    set -l c_magenta ba7ecf

    # ── Gather local info only (fast, no network) ────────────────
    set -l user $USER
    test -n "$user"; or set user (command whoami)
    set -l host (prompt_hostname)

    set -l date_line (command date '+%H:%M:%S|%a %d %b %Y')
    set -l now (string split -m1 '|' -- $date_line)[1]
    set -l today (string split -m1 '|' -- $date_line)[2]
    set -l uname_parts (command uname -rm | string split ' ')
    set -l kernel $uname_parts[1]
    set -l machine $uname_parts[2]

    # Uptime from /proc/uptime (no external process)
    set -l up_seconds (string split -f1 . < /proc/uptime)
    set -l up_d (math -s0 "floor($up_seconds / 86400)")
    set -l up_h (math -s0 "floor(($up_seconds % 86400) / 3600)")
    set -l up_m (math -s0 "floor(($up_seconds % 3600) / 60)")
    set -l up_text
    if test $up_d -gt 0
        set up_text (printf "%d'd %dh %dm" $up_d $up_h $up_m)
    else if test $up_h -gt 0
        set up_text (printf '%dh %dm' $up_h $up_m)
    else
        set up_text (printf '%dm' $up_m)
    end

    # Memory from /proc/meminfo
    set -l mem_total (string replace -rf --filter '^MemTotal:\s+(\d+).*' '$1' < /proc/meminfo)
    set -l mem_avail (string replace -rf --filter '^MemAvailable:\s+(\d+).*' '$1' < /proc/meminfo)
    set -l mem_used_g (printf '%.1f' (math "($mem_total - $mem_avail) / 1048576"))
    set -l mem_total_g (printf '%.1f' (math "$mem_total / 1048576"))

    # Disk on /
    set -l df (command df -Pk / | tail -n 1 | string split -n ' ')
    set -l disk_used (printf '%.1f' (math "$df[3] / 1048576"))
    set -l disk_total (printf '%.1f' (math "$df[2] / 1048576"))

    read -l load1 _rest < /proc/loadavg

    # ── Render ────────────────────────────────────────────────────
    set -l logo_colors $c_bright a47ff7 $c_accent 6b49c4 $c_deep $c_border

    printf '\n'
    for i in 1 2 3 4 5 6
        set_color $logo_colors[$i]
        printf '  █████  '
        set_color normal

        switch $i
            case 1
                set_color $c_bright; printf '\uf303  '
                set_color -o $c_text; printf '%s' $user
                set_color $c_faint; printf ' @ '
                set_color $c_green; printf '%s' $host
                set_color $c_faint; printf '  ·  '
                set_color $c_dim; printf '%s' $machine
            case 2
                set_color $c_accent; printf '\uf017  '
                set_color -o $c_text; printf '%s' $now
                set_color $c_faint; printf '  ·  '
                set_color $c_cyan; printf '\uf073  '
                set_color $c_dim; printf '%s' $today
            case 3
                set_color $c_yellow; printf '\uf252  '
                set_color $c_dim; printf 'up '
                set_color $c_text; printf '%s' $up_text
                set_color $c_faint; printf '  ·  '
                set_color $c_dim; printf 'kernel '
                set_color $c_text; printf '%s' $kernel
            case 4
                set_color $c_cyan; printf '\uf2db  '
                set_color $c_text; printf '%s' $mem_used_g
                set_color $c_dim; printf ' / %s GiB RAM' $mem_total_g
                set_color $c_faint; printf '  ·  '
                set_color $c_magenta; printf '\uf0a0  '
                set_color $c_text; printf '%s' $disk_used
                set_color $c_dim; printf ' / %s GiB' $disk_total
            case 5
                set_color $c_bright; printf '\uf120  '
                set_color $c_text; printf 'fish %s' $version
                set_color $c_faint; printf '  ·  '
                set_color $c_dim; printf 'tide prompt'
                set_color $c_faint; printf '  ·  '
                set_color $c_dim; printf 'load '
                set_color $c_text; printf '%s' $load1
            case 6
                set_color $c_yellow; printf '\uf0eb  '
                set_color $c_dim; printf 'Tip: '
                set_color $c_text; printf 'z <dir>'
                set_color $c_faint; printf ' jump'
                set_color $c_faint; printf '  ·  '
                set_color $c_text; printf 'mkcd <dir>'
                set_color $c_faint; printf ' create + enter'
        end
        printf '\n'
    end
    set_color normal
end
