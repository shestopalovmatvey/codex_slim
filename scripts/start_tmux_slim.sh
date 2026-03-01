#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-}"
SESSION_NAME="${2:-refactor}"

if [[ -z "$PROJECT_DIR" ]]; then
  echo "Usage: $0 /path/to/project [session_name]"
  exit 1
fi

if [[ ! -d "$PROJECT_DIR" ]]; then
  echo "Project directory does not exist: $PROJECT_DIR"
  exit 1
fi

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  echo "tmux session already exists: $SESSION_NAME"
  echo "Attach with: tmux attach -t $SESSION_NAME"
  exit 0
fi

mkdir -p "$PROJECT_DIR/.agents/input" "$PROJECT_DIR/.agents/artifacts" "$PROJECT_DIR/.agents/reports"

tmux new-session -d -s "$SESSION_NAME" -n orchestrator -c "$PROJECT_DIR"
tmux new-window -t "$SESSION_NAME" -n analyst -c "$PROJECT_DIR"
tmux new-window -t "$SESSION_NAME" -n developer -c "$PROJECT_DIR"
tmux new-window -t "$SESSION_NAME" -n reviewer -c "$PROJECT_DIR"
tmux new-window -t "$SESSION_NAME" -n shell -c "$PROJECT_DIR"

echo "Created tmux session: $SESSION_NAME"
echo "Windows: orchestrator, analyst, developer, reviewer, shell"
echo "Attach: tmux attach -t $SESSION_NAME"
