function pacswap
    sudo pacman -Rns $argv[1]
    sudo pacman -S $argv[2]
end
