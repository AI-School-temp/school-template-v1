#!/bin/bash
# ISC Eternity AI 校: 初回セットアップスクリプト
# git clone 後に1回実行して環境構築を完了させる
set -euo pipefail

echo "==================================="
echo " AI 校テンプレート セットアップ"
echo "==================================="

# 1. .env.sandbox ファイル確認
if [ ! -f .env.sandbox ]; then
  cp .env.example .env.sandbox
  echo "✅ .env.sandbox を初期化しました"
else
  echo "✅ .env.sandbox 既に存在"
fi

# 2. hooks に実行権限付与
chmod +x .claude/hooks/*.sh 2>/dev/null || true
echo "✅ .claude/hooks/ 実行権限設定"

# 3. scripts に実行権限付与
chmod +x scripts/*.sh
echo "✅ scripts/ 実行権限設定"

# 4. 依存関係インストール
if [ -f package.json ]; then
  echo "📦 npm install を実行します..."
  npm install
fi

# 5. env-check 実行
./scripts/env-check.sh || true

echo ""
echo "==================================="
echo " セットアップ完了"
echo "==================================="
echo ""
echo "次のステップ:"
echo " 1. .env.sandbox に ANTHROPIC_API_KEY を記入"
echo " 2. Claude Code を起動: claude"
echo ""
