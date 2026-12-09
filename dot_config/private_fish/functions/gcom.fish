function gcom
    if test (count $argv) -eq 0
        echo "Usage: gcom \"message\" OR gcom file1 file2 \"message\""
        return 1
    end

    if test (count $argv) -eq 1
        git add .
        git commit -m "$argv[1]"
    else
        set msg $argv[-1]
        set files $argv[1..-2]
        git add $files
        git commit -m "$msg"
    end
end
