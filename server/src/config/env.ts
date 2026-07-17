import dotenv from 'dotenv';
import path from 'path';

dotenv.config({ path: path.resolve(process.cwd(), '.env') });

// DEFAULT_DEV_PORT：本地开发环境后端默认启动端口。
const DEFAULT_DEV_PORT = 3060;
// DEFAULT_PROD_PORT：生产环境未显式配置 PORT 时的兜底端口。
const DEFAULT_PROD_PORT = 3000;
// defaultPort：根据当前运行环境选择默认端口，显式 PORT 仍然优先。
const defaultPort = process.env.NODE_ENV === 'production' ? DEFAULT_PROD_PORT : DEFAULT_DEV_PORT;

function required(name: string, fallback?: string): string {
  const v = process.env[name] ?? fallback;
  if (v === undefined || v === '') {
    throw new Error(`[env] ${name} 未配置`);
  }
  return v;
}

export const env = {
  nodeEnv: process.env.NODE_ENV || 'development',
  port: Number(process.env.PORT || defaultPort),

  db: {
    host: process.env.DB_HOST || 'localhost',
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'novel_db',
  },

  jwt: {
    userSecret: required('JWT_SECRET', 'dev_user_secret_change_me_please_32chars'),
    adminSecret: required('JWT_ADMIN_SECRET', 'dev_admin_secret_change_me_please_32chars'),
    userExpiresIn: process.env.JWT_EXPIRES_IN || '7d',
    adminExpiresIn: process.env.JWT_ADMIN_EXPIRES_IN || '2d',
  },

  wx: {
    appId: process.env.WX_APPID || '',
    secret: process.env.WX_SECRET || '',
  },

  wxPay: {
    enabled: process.env.WX_PAY_ENABLED === '1',
    mockEnabled: process.env.WX_PAY_MOCK_ENABLED !== '0',
    mchId: process.env.WX_PAY_MCH_ID || '',
    apiKey: process.env.WX_PAY_API_KEY || '',
    notifyUrl: process.env.WX_PAY_NOTIFY_URL || '',
    body: process.env.WX_PAY_BODY || '星见小说VIP会员',
  },

  upload: {
    dir: process.env.UPLOAD_DIR || './uploads',
    maxSize: Number(process.env.UPLOAD_MAX_SIZE || 5 * 1024 * 1024),
  },

  cos: {
    secretId: process.env.COS_SECRET_ID || '',
    secretKey: process.env.COS_SECRET_KEY || '',
    bucket: process.env.COS_BUCKET || '',
    region: process.env.COS_REGION || '',
    domain: process.env.COS_DOMAIN || '',
  },
};
