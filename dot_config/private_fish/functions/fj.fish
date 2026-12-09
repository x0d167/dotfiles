function fj
    set dir (find . -type d 2>/dev/null | fzf)
    if test -n "$dir"
        cd $dir
    end
end
