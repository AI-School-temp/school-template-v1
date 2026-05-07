#!/bin/bash
# ISC Eternity 規律7 ブロック C: コミット前シークレット検出
# 検出時は exit 2 でコミットをブロックし、Claude に理由を通知する
set -uo pipefail

# 検出パターン
PATTERNS=(
  "sk-[a-zA-Z0-9]{20,}"                          # OpenAI API keys
  "ntn_[a-zA-Z0-9]{40,}"                         # Notion tokens
  "AIza[0-9A-Za-z_-]{35}"                        # Google API keys
  "ghp_[a-zA-Z0-9]{36}"                          # GitHub personal access tokens
  "Bearer [a-zA-Z0-9_\-\.]{20,}"                 # Bearer tokens
  "-----BEGIN [A-Z ]+ PRIVATE KEY-----"          # Private keys
)

# ステージング対象ファイルをスキャン
FILES=$(git diff --cached --name-only --diff-filter=ACM 2>/dev/null | grep -v -E '^\.env\.(example|sandbox|dev|staging|prod)$' || true)

if [ -z "$FILES" ]; then
  exit 0
fi

DETECTED=0
DETECTION_LOG=""

for FILE in $FILES; do
  # .env.example 以外の .env* は強制除外（gitignoreされているはずだが念のため）
  if [[ "$FILE" =~ ^\.env\. && "$FILE" != ".env.example" ]]; then
    continue
  fi

  # バイナリファイル除外
  if ! file "$FILE" 2>/dev/null | grep -q text; then
    continue
  fi

  for PATTERN in "${PATTERNS[@]}"; do
    if grep -nE "$PATTERN" "$FILE" > /dev/null 2>&1; then
      LINE=$(grep -nE "$PATTERN" "$FILE" | head -1 | cut -d: -f1)
      DETECTION_LOG="${DETECTION_LOG}\n - $FILE:$LINE にパターン '$PATTERN' 検出"
      DETECTED=1
    fi
  done
done

if [ $DETECTED -eq 1 ]; then
  # Claude に見える形で出力
  echo "【シークレット検出によるコミットブロック】" >&2
  echo -e "$DETECTION_LOG" >&2
  echo "" >&2
  echo "対応手順:" >&2
  echo " 1. 該当箇所を環境変数化（process.env.XXX 形式）" >&2
  echo " 2. 値は .env.sandbox に退避（gitignore）" >&2
  echo " 3. .env.example にキー名のみ追記" >&2
  echo " 4. 外部送信系キー（LINE_NOTIFY_TOKEN, SMTP_* など）だった場合のみ、受講生から AI校スタッフに報告" >&2
  exit 2 # Claude Code に tool blocking を伝える exit code
fi

exit 0
