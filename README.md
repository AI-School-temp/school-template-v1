# school-template-v1 セットアップガイド

受講申込から 15 分以内にセットアップを完了させるガイドです。

## ✅ セットアップ手順（3ステップ）

### ステップ 1：このテンプレートから自分のリポジトリを作成（3分）

1. GitHub で「Use this template」をクリック
2. リポジトリ名を入力（例：`ai-school-myproject`）
3. **Private** にチェック
4. 「Create repository from template」をクリック

**あなたの GitHub アカウントに、プライベートなリポジトリが作成されます**

### ステップ 2：ローカルに clone + セットアップ（8分）

```bash
git clone git@github.com:your-username/ai-school-myproject.git
cd ai-school-myproject

# 初回セットアップ
npm install
scripts/setup.sh

# 環境確認
scripts/env-check.sh
```

### ステップ 3：Claude Code 起動（2分）

```bash
claude
```

Claude Code が起動します。CLAUDE.md を読んで、開発を開始してください。

---

## 📋 重要な 3 ルール（CLAUDE.md に詳細あり）

| ルール | 例 |
|--------|-----|
| **1. API キーは .env に** | `process.env.ANTHROPIC_API_KEY` |
| **2. 要件は数値で** | 「5秒以内」「3クリック以内」 |
| **3. 作る前に 3 つ問え** | 既存で解決できないか / 作らないと何が起きるか / 誰の役に立つか |

---

## 🔒 セキュリティー

- **API キー直書き**は hooks がブロックします
- **git push** はブロックされています（誤 push 防止）
- **rm -rf** はブロックされています（誤削除防止）
- **外部送信**（LINE・メール）は sandbox で自動無効化

**受講生の顧客情報を安全に扱えます**

---

## ❓ わからないことがあったら

Claude に聞いてください。例：

```
このエラーが出ました：

Error: ANTHROPIC_API_KEY is not defined

どうすればいいですか？
```

---

## 📅 受講期間について

- ✅ 受講中：このテンプレートは **あなただけ** が使えます
- ❌ 受講終了後：ISC のアカウントから削除されます
- ✅ 自分のリポジトリ：永遠に自分のものです

---

## サポート

AI 校スタッフに問い合わせてください。
