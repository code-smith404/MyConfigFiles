function dconfig --description 'Edit dwm sources (default: config.h)'
    set -l file config.h
    test (count $argv) -gt 0; and set file $argv[1]
    set -q EDITOR; or set -gx EDITOR nvim
    $EDITOR $HOME/dwm/$file
end
