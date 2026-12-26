#!/usr/bin/env bash
pane=$1
direction=$2
scroll="$(dirname "$0")/plugins/tmux-smooth-scroll/src/scroll.sh"

if [[ $3 != 1 && -x $scroll ]]; then
    TMUX_PANE=$pane exec "$scroll" "$direction" halfpage
fi

height=$(tmux display-message -pt "$pane" '#{pane_height}') || exit
lines=$(tmux show-option -gqv @smooth-scroll-halfpage)
for ((i = 0; i < ${lines:-height / 2}; i++)); do
    tmux send-keys -t "$pane" -X "cursor-$direction" || exit
    sleep 0.01
done
