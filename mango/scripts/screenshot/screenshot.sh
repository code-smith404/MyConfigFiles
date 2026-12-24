#!/usr/bin/env bash
# Screenshot helper shared by mangowm (Wayland) and dwm (X11).
# Usage: screenshot.sh [fullscreen|region] [clipboard|save]
set -euo pipefail

mode="${1:-fullscreen}"   # fullscreen | region
action="${2:-clipboard}"  # clipboard | save
screenshot_dir="$HOME/Pictures/Screenshots"

if [[ "$action" == "save" ]]; then
    mkdir -p "$screenshot_dir"
    out="$screenshot_dir/${mode}-$(date +%Y%m%d-%H%M%S).png"
else
    out=$(mktemp -t screenshot-XXXXXX.png)
    trap 'rm -f "$out"' EXIT
fi

if [[ -n "${WAYLAND_DISPLAY:-}" ]] && command -v grim >/dev/null 2>&1; then
    # Wayland (mangowm): grim + slurp + wl-copy
    args=()
    if [[ "$mode" == "region" ]]; then
        selection=$(slurp -d) || exit 0
        [[ -n "$selection" ]] || exit 0
        args=(-g "$selection")
    fi
    grim "${args[@]}" "$out"
    if [[ "$action" == "clipboard" ]]; then
        wl-copy < "$out"
    fi
elif [[ -n "${DISPLAY:-}" ]] && command -v maim >/dev/null 2>&1; then
    # X11 (dwm): maim + xclip
    args=()
    if [[ "$mode" == "region" ]]; then
        args=(-s)
    fi
    maim "${args[@]}" "$out" || exit 0
    if [[ "$action" == "clipboard" ]]; then
        xclip -selection clipboard -t image/png -i "$out"
    fi
else
    echo "screenshot: no supported display server/tools found" >&2
    exit 1
fi
