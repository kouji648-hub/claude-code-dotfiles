# Claude Code Multi-Agent Environment Dotfiles

Claude Code Max（Opus 4.6 + Sonnet 4.5）の効率的な運用環境設定ファイル群。

## 📁 ディレクトリ構成

```
.dotfiles/
├── README.md                    # このファイル
├── tmux/
│   └── studio-pages-session.sh # プロジェクト専用tmuxセッション
├── bin/
│   ├── claude-dashboard        # 使用量ダッシュボード
│   └── claude-timer            # 5時間制限タイマー
├── claude/
│   ├── ROUTING.md              # モデル選択ルール
│   ├── MEMORY.md               # 運用ノウハウ
│   └── MULTI_AGENT_SETUP.md    # セットアップガイド
└── zsh/
    └── aliases.zsh             # エイリアス定義
```

## 🚀 インストール

### 1. リポジトリをクローン

```bash
cd ~
git clone <your-repo-url> .dotfiles
```

### 2. シンボリックリンクを作成

```bash
# tmuxスクリプト
mkdir -p ~/.tmux
ln -sf ~/.dotfiles/tmux/studio-pages-session.sh ~/.tmux/studio-pages-session.sh
chmod +x ~/.tmux/studio-pages-session.sh

# binスクリプト
mkdir -p ~/.local/bin
ln -sf ~/.dotfiles/bin/claude-dashboard ~/.local/bin/claude-dashboard
ln -sf ~/.dotfiles/bin/claude-timer ~/.local/bin/claude-timer
chmod +x ~/.local/bin/claude-dashboard
chmod +x ~/.local/bin/claude-timer

# Claudeメモリファイル
mkdir -p ~/.claude/projects/-Users-$(whoami)/memory
ln -sf ~/.dotfiles/claude/ROUTING.md ~/.claude/projects/-Users-$(whoami)/memory/ROUTING.md
ln -sf ~/.dotfiles/claude/MEMORY.md ~/.claude/projects/-Users-$(whoami)/memory/MEMORY.md
ln -sf ~/.dotfiles/claude/MULTI_AGENT_SETUP.md ~/.claude/projects/-Users-$(whoami)/memory/MULTI_AGENT_SETUP.md

# zshエイリアス
echo "\n# Load Claude Code Multi-Agent Aliases" >> ~/.zshrc
echo "source ~/.dotfiles/zsh/aliases.zsh" >> ~/.zshrc
```

### 3. シェルをリロード

```bash
source ~/.zshrc
```

## 📖 使い方

### プロジェクト専用tmuxセッション起動

```bash
studio-start
```

### モデル切り替え

```bash
# Opus 4.6に切り替え（高度なタスク用）
claude-opus

# Sonnet 4.5に切り替え（通常タスク用）
claude-sonnet
```

### 使用状況モニタリング

```bash
# ダッシュボード表示
claude-dashboard

# 使用状況確認
claude-status

# 5時間制限タイマー
claude-timer
```

## 🎯 コスト最適化目標

- **Sonnet使用率**: 90%
- **Opus使用率**: 10%
- **月間推定コスト**: $10-15（Max契約内）

## 📚 詳細ドキュメント

- `claude/ROUTING.md` - モデル選択基準の詳細
- `claude/MEMORY.md` - マルチエージェント運用のベストプラクティス
- `claude/MULTI_AGENT_SETUP.md` - セットアップ完了ガイド

## ⚠️ 注意事項

### TOS準拠
- Anthropic公式APIのみ使用
- 非公式プロキシ（Antigravity等）は使用しない
- settings.jsonの非Anthropicモデル設定は禁止

### 安全性
- モデル切り替え前に自動バックアップ作成
- 5時間制限タイマーで使いすぎ防止
- プロジェクト切り替えで実質延長可能

## 🔧 トラブルシューティング

### エイリアスが認識されない

```bash
source ~/.zshrc
```

### tmuxがインストールされていない

```bash
brew install tmux
```

### jqがインストールされていない

```bash
brew install jq
```

## 📝 ライセンス

MIT License

## 👤 作成者

実装日: 2026-02-15  
実装者: Claude Sonnet 4.5
