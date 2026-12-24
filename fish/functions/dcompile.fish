function dcompile --description 'Rebuild and install dwm (make clean && make && install)'
    set -l dir $HOME/dwm
    pushd $dir; or return 1
    if make clean; and make
        sudo install -Dm755 dwm /usr/local/bin/dwm
        or begin; popd; return 1; end
    else
        popd
        return 1
    end
    popd
end
