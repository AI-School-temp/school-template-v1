// ISC Eternity AI 校: 環境変数ローダー
// sandbox 環境専用（本番環境には対応していません）
const path = require('path');
const fs = require('fs');
const dotenv = require('dotenv');

const APP_ENV = process.env.APP_ENV || 'sandbox';
const VALID_ENVS = ['sandbox']; // sandbox のみ

if (!VALID_ENVS.includes(APP_ENV)) {
  console.error(`[env] school-template は sandbox 環境のみ使用できます`);
  console.error(`[env] APP_ENV は必ず 'sandbox' に設定してください`);
  process.exit(1);
}

const envFile = path.resolve(process.cwd(), `.env.${APP_ENV}`);

if (!fs.existsSync(envFile)) {
  console.error(`[env] ${envFile} が存在しません`);
  console.error(`[env] .env.example を参考に ${envFile} を作成してください`);
  process.exit(1);
}

dotenv.config({ path: envFile });

// sandbox では外部送信系の環境変数を強制無効化
// 受講生が誤って LINE 通知などを送らないようにする
if (APP_ENV === 'sandbox') {
  const externalKeys = ['SMTP_HOST', 'SMTP_USER', 'SMTP_PASSWORD', 'LINE_NOTIFY_TOKEN', 'SLACK_WEBHOOK_URL', 'STRIPE_SECRET_KEY'];
  for (const key of externalKeys) {
    if (process.env[key]) {
      console.warn(`[env] sandbox 環境では ${key} を無視します（顧客情報保護のため）`);
      delete process.env[key];
    }
  }
}

console.log(`[env] APP_ENV=${APP_ENV} として ${envFile} を読み込みました`);

module.exports = { APP_ENV, envFile };
