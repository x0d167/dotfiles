function fzff
    set file (find . -type f 2>/dev/null | fzf)
    if test -n "$file"
        nvim $file
    end
end
