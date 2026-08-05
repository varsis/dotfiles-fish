#!/usr/bin/env fish

set -l input (cat | string collect)
set -l event (echo $input | jq -r '.hook_event_name // "unknown"')

# Stop fires again when another Stop hook continues the turn.
if test "$event" = Stop
    and test (echo $input | jq -r '.stop_hook_active // false') = true
    exit 0
end

set -l body
switch $event
    case Notification
        set body (echo $input | jq -r '.message // "Needs your input"')
    case Elicitation
        set body "An MCP server is asking for input"
    case Stop
        set body "Turn finished"
    case '*'
        set body $event
end

# OSC 777 is ;-delimited and control-char terminated, so sanitise the payload.
set body (string replace -ra '[[:cntrl:]]' '' -- $body | string replace -a ';' ',' | string sub -l 120)

set -l title "Claude Code"
set -l focused 0
if set -q TMUX
    set title (tmux display-message -p -t $TMUX_PANE 'Claude · #{session_name}:#{window_index}')
    set focused (tmux display-message -p -t $TMUX_PANE \
        '#{&&:#{session_attached},#{&&:#{window_active},#{pane_active}}}')
end
set title (string replace -ra '[[:cntrl:]]' '' -- $title | string replace -a ';' ',')

# --- 1. Desktop notification: raw OSC 777 straight to Ghostty's pty. ---
set -l sent 0
if set -q TMUX; and test "$focused" != 1
    set -l session (tmux display-message -p -t $TMUX_PANE '#{session_name}')
    for tty in (tmux list-clients -t $session -F '#{client_tty}' 2>/dev/null)
        if test -w $tty
            printf '\033]777;notify;%s;%s\007' $title $body >$tty
            set sent 1
        end
    end
end

if test $sent -eq 0; and test "$focused" != 1
    if command -q notify-send
        notify-send $title $body
    else if command -q terminal-notifier
        terminal-notifier -title $title -message $body
    else if test (uname) = Darwin
        osascript -e "display notification \"$body\" with title \"$title\""
    end
end

# --- 2. BEL through Claude Code's own write path, so tmux flags the window. ---
printf '%s\n' '{"terminalSequence":"\u0007","suppressOutput":true}'
