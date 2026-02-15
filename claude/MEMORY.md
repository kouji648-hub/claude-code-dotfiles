# Memory

## studio-agent-line-pages プロジェクト
- リポジトリ: `~/projects/studio-agent-line-pages`
- テストURL: https://kouji648-hub.github.io/studio-agent-line/pattern-b-timing.html
- Playwright テストは Firefox を使い、GitHub Pages URL を基準にする
- `git push origin master` で GitHub Pages 自動デプロイ

### 料金カードの統一ルール
- **土日祝+¥3,000**: 出張ニューボーン（ライト・ベーシック）以外の全プランに `※土日祝+¥3,000` を subtitle に記載
- **訪問着の記載**: リッチメッセージカードの features から訪問着の項目は削除（お宮参りの訪問着込みプランなどプラン自体に含まれる場合は除く）
- **兄弟訴求**: `addSiblingAppeal()` に宣伝文（「おそろいコーデ〜」「人気のオプション」等）は入れない

### 画像ギャラリーの構成
- ニューボーンスタジオ: `assets/images/newborn/` (7枚)
- ニューボーン出張: `assets/images/newborn-home/` (10枚)
- お宮参りスタジオ: `assets/images/omiyamairi/` (8枚)
- お宮参りイントロ: `assets/images/omiyamairi-intro/` (8枚) — 撮影場所選択前に表示
- バースデー: `assets/images/birthday/` (12枚)
- 七五三: `assets/images/shichigosan/` (9枚) — 「着物＋洋装（2着）がいい」選択時、キャンペーンメッセージの後に表示（3歳・5歳・7歳共通）
- 未実装: マタニティ、ファミリー（画像素材待ち）

### デプロイ後の確認フロー
- 写真更新後は必ず `git push` してから、GitHub Pages URL で Playwright テストを実行して確認する

## Claude Code 設定の注意点
- `~/.claude/settings.json` の `model` や `ANTHROPIC_BASE_URL` を DeepSeek 等の非 Anthropic モデルに変更すると、Claude Code 自体が動作しなくなる
- DeepSeek を使いたい場合は、アプリケーションコード側（FastAPI バックエンド等）で API を呼ぶこと。Claude Code の設定は触らない

## マルチエージェント運用のベストプラクティス

### モデル選択の実践知
- **Opus 4.6**: アーキテクチャ設計、セキュリティレビュー、複雑な問題解決（1日10タスク以内）
- **Sonnet 4.5**: 通常実装、テスト、ドキュメント、リファクタリング（デフォルト）
- 詳細なルーティング基準は `ROUTING.md` を参照

### tmuxセッション管理の規約
- プロジェクト専用セッション名: `<project-name>` (例: `studio-pages`)
- Window 1: メインエージェント（Sonnet デフォルト）
- Window 2-3: サブエージェント（並列タスク用）
- Window 4: モニタリング（git status、使用状況）

### 各モデルの苦手分野（回避パターン）
- **Opus**: 単純作業の繰り返し（コスト無駄）
- **Sonnet**: 根本原因が不明な複雑バグ（Opusに任せる）
- **共通**: 5時間制限間際の長時間タスク（分割必須）

### コスト最適化の実績
- Sonnet使用率: 90%目標
- Opus使用率: 10%以内
- 日次チェック: `claude-dashboard` で確認
- 月次目標: $10-15（Max契約内）

### 並列実行の成功パターン
- 異なるファイル編集: OK（例: HTML実装 + 画像最適化 + テスト作成）
- 同一ファイル編集: NG（マージコンフリクト発生）
- 依存関係あり: 直列実行必須（例: API実装 → テスト → デプロイ）
