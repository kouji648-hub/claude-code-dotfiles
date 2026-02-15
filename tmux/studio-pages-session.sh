#!/bin/bash
SESSION="studio-pages"
PROJECT_DIR="$HOME/projects/studio-agent-line-pages"

# セッション作成（既存の場合はアタッチ）
tmux has-session -t $SESSION 2>/dev/null
if [ $? != 0 ]; then
  # 新規作成
  tmux new-session -d -s $SESSION -n "main" -c $PROJECT_DIR
  tmux send-keys -t $SESSION:main "claude" C-m

  # サブウィンドウ（画像処理用）
  tmux new-window -t $SESSION:2 -n "images" -c "$PROJECT_DIR/assets/images"

  # サブウィンドウ（テスト用）
  tmux new-window -t $SESSION:3 -n "test" -c $PROJECT_DIR

  # 監視ウィンドウ
  tmux new-window -t $SESSION:4 -n "monitor" -c $PROJECT_DIR
  tmux split-window -h -t $SESSION:monitor
  tmux send-keys -t $SESSION:monitor.0 "git status --short" C-m
  tmux send-keys -t $SESSION:monitor.1 "echo 'Model usage monitoring...'" C-m

  tmux select-window -t $SESSION:main
fi

tmux attach-session -t $SESSION
