#!/bin/bash
# ISC Eternity AI 校: 環境整合性チェック
# .env.sandbox が存在・gitignore されているか確認
set -uo pipefail

APP_ENV="${APP_ENV:-sandbox}"

echo "==================================="
echo " AI 校環境チェック"
echo "==================================="
echo "APP_ENV: $APP_ENV"
echo "Expected env file: .env.$APP_ENV"
echo ""

# 1. ファイル存在確認
if [ ! -f ".env.$APP_ENV" ]; then
  echo "❌ .env.$APP_ENV が存在しません"
  echo "対応: cp .env.example .env.$APP_ENV"
  exit 1
fi

echo "✅ .env.$APP_ENV 存在"

# 2. gitignore 確認
if ! git check-ignore ".env.$APP_ENV" > /dev/null 2>&1; then
  echo "⚠️  .env.$APP_ENV が gitignore されていません"
fi

# 3. hooks 権限確認
if [ ! -x ".claude/hooks/pre-commit-secret-scan.sh" ]; then
  echo "⚠️  .claude/hooks/pre-commit-secret-scan.sh が実行権限なし"
  echo "対応: chmod +x .claude/hooks/*.sh"
fi

echo ""
echo "==================================="
echo " チェック完了"
echo "==================================="
