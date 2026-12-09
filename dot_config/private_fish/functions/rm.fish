# Replace rm with trash workflow
function rm
    if type -q trash
        trash -v $argv
    else
        command rm -i $argv
    end
end
