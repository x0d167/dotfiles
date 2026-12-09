function gundo
    git reset --soft HEAD~1
    echo "Commit undone (soft)."
end
