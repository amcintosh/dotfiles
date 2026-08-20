#!/usr/bin/env bash
WITH_DEPLOY="false"

while getopts "d" opt; do
    case "${opt}" in
        d)
            WITH_DEPLOY="true"
            ;;
        *)
            echo "Invalid option"
            exit 1
            ;;
    esac
done
shift $((OPTIND - 1))

SESSION=$(basename "$PWD")

if tmux has-session -t "$SESSION" 2>/dev/null; then
  tmux attach-session -t "${SESSION}:claude"
  exit 0
fi

tmux new-session -d -s "$SESSION" -n "claude"

tmux new-window -t "${SESSION}" -n "Andrew"

tmux select-window -t "${SESSION}:claude"

if [ "$WITH_DEPLOY" = "true" ]; then
    tmux send-keys -t "${SESSION}:claude" "claude --model opusplan --add-dir ../infra/${SESSION}-deployment" C-m
else
    tmux send-keys -t "${SESSION}:claude" "claude --model opusplan" C-m
fi

tmux attach-session -t "${SESSION}:claude"
