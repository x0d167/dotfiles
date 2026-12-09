# 📁 Smart cd
function cd
    if test (count $argv) -gt 0
        builtin cd $argv
    else
        builtin cd ~
    end

    # Add PWD to zoxide
    if type -q zoxide
        zoxide add .
    end

    # List contents
    ls
end
