#!/bin/bash
# ISC Eternity: rm -rf の無条件ブロック
# 誤削除は不可逆。必ず仁義承認を経て個別実行する
set -uo pipefail

# stdin から tool input を取得
INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // ""' 2>/dev/null || echo "")

# rm -rf または rm -fr のパターン検出
if echo "$COMMAND" | grep -qE 'rm\s+(-rf|-fr|--recursive\s+--force)'; then
  # ただし /tmp 配下や node_modules は例外的に許可
  if echo "$COMMAND" | grep -qE '(/tmp/|node_modules|\.next|dist|build|coverage)'; then
    exit 0
  fi

  echo "【rm -rf ブロック】" >&2
  echo "コマンド: $COMMAND" >&2
  echo "" >&2
  echo "理由: rm -rf は不可逆な削除。仁義承認が必要な5類型 ⑤ に該当。" >&2
  echo "対応: 削除対象を明示して仁義に承認依頼を出す。" >&2
  exit 2
fi

exit 0
