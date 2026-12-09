function git-as
    set -lx GIT_SSH_COMMAND "ssh -i ~/.ssh/id_yb_key$argv[1]"
    git $argv[2..-1]
end
