function cat
    if type -q batcat
        batcat --plain --paging=never $argv
    else if type -q bat
        bat --plain --paging=never $argv
    else
        command cat $argv
    end
end
