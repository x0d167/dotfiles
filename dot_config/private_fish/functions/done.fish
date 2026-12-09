# HEAVILY modified from franciscolourenco/done. Cut the fluff and stabilized a few things

if not status is-interactive
    exit
end

set -g __done_version 3.2.0

# --- One-time environment detection ---
set -g __done_display_server none
set -g __done_notifier none
set -g __done_in_tmux 0

# Detect display server
if test -n "$HYPRLAND_INSTANCE_SIGNATURE"
    set __done_display_server hyprland
else if test "$XDG_SESSION_DESKTOP" = gnome
    set __done_display_server gnome
end

# TODO
# Detect notifier: Kitty > Foot > notify-send
# if set -q KITTY_WINDOW_ID
#     set __done_notifier kitty
# else if string match -q "foot*" "$TERM"
#     set __done_notifier foot
# else
#     set __done_notifier notify-send
# end
set __done_notifier notify-send

# Detect tmux
if test -n "$TMUX"
    set __done_in_tmux 1
    set -g __done_tmux_pane "$TMUX_PANE"
end

# Bail if unsupported
test "$__done_display_server" = none; and exit

# --- Configuration ---
set -q __done_min_cmd_duration; or set -g __done_min_cmd_duration 5000
set -q __done_notify_sound; or set -g __done_notify_sound 0
set -q __done_notification_duration; or set -g __done_notification_duration 3000
set -q __done_tmux_pane_format; or set -g __done_tmux_pane_format '[#{window_index}]'
set -q __done_exclude; or set -g __done_exclude '^git (?!push|pull|fetch)'

# Precompile exclude patterns into single regex
set -g __done_exclude_combined (string join "|" $__done_exclude)

set -g __done_initial_window_id ''

# --- Core functions ---

function __done_get_focused_window_id
    if test "$__done_display_server" = hyprland
        hyprctl -j activewindow 2>/dev/null | jq -r '.address'
    else
        gdbus call --session \
            --dest org.gnome.Shell \
            --object-path /org/gnome/Shell \
            --method org.gnome.Shell.Eval \
            'global.display.focus_window.get_id()' \
        | string replace -r '.*uint32 ([0-9]+).*' '$1'
    end
end

function __done_is_process_window_focused
    test "$__done_initial_window_id" = (__done_get_focused_window_id); or return 1

    if test "$__done_in_tmux" -eq 1
        test (tmux display-message -p -t "$__done_tmux_pane" '#{session_attached}#{window_active}') = "11"; or return 1
    end

    return 0
end

function __done_humanize_duration -a ms
    set -l total_s (math --scale=0 "$ms/1000")
    set -l s (math "$total_s % 60")
    set -l m (math "$total_s / 60 % 60")
    set -l h (math "$total_s / 3600")

    if test $h -gt 0
        printf "%dh %dm %ds" $h $m $s
    else if test $m -gt 0
        printf "%dm %ds" $m $s
    else
        printf "%ds" $s
    end
end

function __done_notify -a title -a message -a exit_status
    switch $__done_notifier
        case kitty
            printf "\x1b]99;i=done:d=0;%s\x1b\\" "$title"
            printf "\x1b]99;i=done:d=1:p=body;%s\x1b\\" "$message"
        case foot
            printf "\x1b]9;%s — %s\x07" "$title" "$message"
        case '*'
            set -l urgency normal
            test "$exit_status" -ne 0; and set urgency critical
            notify-send \
                --hint=int:transient:1 \
                --urgency="$urgency" \
                --icon=utilities-terminal \
                --app-name=fish \
                --expire-time="$__done_notification_duration" \
                "$title" "$message"
            test "$__done_notify_sound" -eq 1; and echo -e "\a"
    end
end

# --- Event handlers ---

function __done_started --on-event fish_preexec
    set -g __done_initial_window_id (__done_get_focused_window_id)
end

function __done_ended --on-event fish_postexec
    set -l exit_status $status
    set -l dur $CMD_DURATION

    if test -z "$dur"
        return
    end
    if test "$dur" -le "$__done_min_cmd_duration"
        return
    end

    __done_is_process_window_focused; and return
    string match -qr -- "$__done_exclude_combined" "$argv[1]"; and return

    set -l human (__done_humanize_duration "$dur")
    set -l title "Done in $human"
    test "$exit_status" -ne 0; and set title "Failed ($exit_status) after $human"

    set -l wd (string replace --regex "^$HOME" "~" "$PWD")
    set -l message "$wd/ $argv[1]"

    if test "$__done_in_tmux" -eq 1
        set -l pane_info (tmux display-message -p -t "$__done_tmux_pane" "$__done_tmux_pane_format" 2>/dev/null)
        test -n "$pane_info"; and set message "$pane_info $message"
    end

    __done_notify "$title" "$message" "$exit_status"
end

function __done_uninstall -e done_uninstall
    functions -e __done_ended __done_started __done_get_focused_window_id
    functions -e __done_is_process_window_focused __done_humanize_duration __done_notify
    set -e __done_version __done_display_server __done_notifier __done_in_tmux
    set -e __done_tmux_pane __done_initial_window_id __done_min_cmd_duration
    set -e __done_exclude __done_exclude_combined __done_notify_sound
    set -e __done_tmux_pane_format __done_notification_duration
end
