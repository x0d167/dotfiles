# ~/.config/fish/functions/t.fish
# A child process can't change your shell's cwd, so tele writes the target dir to a file and this cds.
function t --description 'tele: fuzzy find + manage files, cd on exit'
    set -l tmp (mktemp)
    command tele --cwd-file $tmp $argv
    set -l dir (cat $tmp)
    rm -f $tmp
    if test -n "$dir" -a -d "$dir"
        cd $dir
    end
end

# in config.fish (fish 4 key syntax; on fish 3 use \cf; add -M insert if you use vi mode):
# bind ctrl-f 't; commandline -f repaint'
