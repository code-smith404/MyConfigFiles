# fzf.fish override: variable search on Ctrl+Alt+V instead of Ctrl+V
# (Ctrl+V / Ctrl+Shift+V are paste in urxvt).
# Named zzz-* so it is sourced after fzf.fish and wins.
if status is-interactive
    fzf_configure_bindings --variables=ctrl-alt-v
end
