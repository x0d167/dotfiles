function z
    if type -q __zoxide_z
        __zoxide_z $argv
        ls
    else
        echo "zoxide not initialized"
    end
end
