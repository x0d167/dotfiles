function listtypes
    # Use the first argument as target, or default to current folder "."
    set -l target $argv[1]
    if test -z "$target"
        set target "."
    end

    # Check if directory actually exists
    if not test -d $target
        echo "Error: '$target' is not a valid directory."
        return 1
    end

    # Run the scan
    echo "Scanning extensions in '$target'..."
    find $target -type f | awk -F. 'NF>1 {print tolower($NF)}' | sort | uniq -c | sort -nr
end
