function _tide_item_err --description 'Show non-zero exit codes from the last pipeline'
    set -q _tide_pipestatus[1] || return
    string match -qv 0 -- $_tide_pipestatus || return

    fish_status_to_signal $_tide_pipestatus | string replace -r '^SIG' '' | string join '|' | read -l out
    _tide_print_item err $tide_err_icon' ' $out
end
