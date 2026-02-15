# ========================================
# Claude Code Multi-Agent Aliases
# （純正Claude Code用 - TOS準拠）
# ========================================

# プロジェクト専用tmuxセッション起動
alias studio-start='~/.tmux/studio-pages-session.sh'

# モデル切り替え（純正Claude Code用）
# 注意: settings.jsonを直接編集するため、使用は慎重に
claude-opus() {
  if [ -f ~/.claude/settings.json ]; then
    cp ~/.claude/settings.json ~/.claude/settings.json.bak
    sed -i '' 's/"model": ".*"/"model": "opus"/' ~/.claude/settings.json
    echo "✅ Switched to Opus 4.6 (settings.json updated)"
  else
    echo "⚠️  ~/.claude/settings.json not found"
  fi
}

claude-sonnet() {
  if [ -f ~/.claude/settings.json ]; then
    cp ~/.claude/settings.json ~/.claude/settings.json.bak
    sed -i '' 's/"model": ".*"/"model": "sonnet"/' ~/.claude/settings.json
    echo "✅ Switched to Sonnet 4.5 (settings.json updated)"
  else
    echo "⚠️  ~/.claude/settings.json not found"
  fi
}

# Claude Code 使用状況確認
claude-status() {
  if [ -f ~/.claude/history.jsonl ]; then
    echo "📊 Recent model usage:"
    tail -20 ~/.claude/history.jsonl 2>/dev/null | jq -r '.model // "unknown"' | sort | uniq -c
  else
    echo "⚠️  ~/.claude/history.jsonl not found"
  fi
}
