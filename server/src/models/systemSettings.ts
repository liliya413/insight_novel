import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface SystemSettingRow extends RowDataPacket {
  id: number;
  setting_key: string;
  setting_value: string | null;
  setting_group: string;
  description: string | null;
  created_at: string;
  updated_at: string;
}

// DEFAULT_SETTINGS：系统默认配置项，保证后台页面和小程序公开配置接口都有可维护的数据。
const DEFAULT_SETTINGS = [
  { key: 'site_name', value: '星见小说', group: 'basic', description: '站点名称' },
  { key: 'site_logo', value: '', group: 'basic', description: '站点 Logo' },
  { key: 'site_description', value: '网络小说阅读平台', group: 'basic', description: '站点描述' },
  { key: 'user_agreement_url', value: '', group: 'basic', description: '用户协议地址' },
  { key: 'privacy_policy_url', value: '', group: 'basic', description: '隐私政策地址' },
  { key: 'about_us', value: '', group: 'basic', description: '关于我们' },
  { key: 'home_channels', value: '推荐,男生,女生,出版', group: 'operation', description: '小程序首页频道，英文逗号分隔' },
  { key: 'hot_search_keywords', value: '玄幻,修仙,都市,系统,重生,末日,女频,完本', group: 'operation', description: '热门搜索词，英文逗号分隔' },
  { key: 'free_chapter_count', value: '5', group: 'business', description: '默认免费章节数' },
  { key: 'comment_audit', value: '1', group: 'business', description: '评论是否先审后发 1是 0否' },
  { key: 'register_open', value: '1', group: 'business', description: '是否开放注册 1是 0否' },
  { key: 'wx_pay_enabled', value: '0', group: 'payment', description: '微信支付是否启用 1是 0否' },
  { key: 'wx_pay_mch_id', value: '', group: 'payment', description: '微信支付商户号 MCH_ID' },
  { key: 'wx_pay_notify_url', value: '', group: 'payment', description: '微信支付回调地址' },
  { key: 'wx_pay_mock_enabled', value: '1', group: 'payment', description: '开发环境模拟支付 1开启 0关闭' },
];

export const SystemSettingsModel = {
  async ensureDefaults(): Promise<void> {
    for (const item of DEFAULT_SETTINGS) {
      await pool.query<ResultSetHeader>(
        `INSERT INTO system_settings(setting_key, setting_value, setting_group, description)
         VALUES (?,?,?,?)
         ON DUPLICATE KEY UPDATE
           setting_group = IF(setting_group IS NULL OR setting_group = '', VALUES(setting_group), setting_group),
           description = IF(description IS NULL OR description = '', VALUES(description), description)`,
        [item.key, item.value, item.group, item.description]
      );
    }
  },

  async listAll(): Promise<SystemSettingRow[]> {
    await this.ensureDefaults();
    const [rows] = await pool.query<SystemSettingRow[]>(
      `SELECT id, setting_key, setting_value, setting_group, description, created_at, updated_at
         FROM system_settings ORDER BY setting_group, id ASC`
    );
    return rows;
  },

  async getValue(key: string): Promise<string | null> {
    await this.ensureDefaults();
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT setting_value FROM system_settings WHERE setting_key = ? LIMIT 1`,
      [key]
    );
    return rows[0] ? (rows[0].setting_value as string | null) : null;
  },

  async publicMap(keys: string[]): Promise<Record<string, string>> {
    await this.ensureDefaults();
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT setting_key, setting_value FROM system_settings WHERE setting_key IN (?)`,
      [keys]
    );
    const result: Record<string, string> = {};
    for (const row of rows) {
      result[String(row.setting_key)] = String(row.setting_value ?? '');
    }
    return result;
  },

  async upsertMany(items: Array<{ key: string; value: string }>): Promise<void> {
    for (const it of items) {
      await pool.query<ResultSetHeader>(
        `INSERT INTO system_settings(setting_key, setting_value, setting_group, description)
         VALUES (?,?,?,?)
         ON DUPLICATE KEY UPDATE setting_value = VALUES(setting_value)`,
        [it.key, it.value, DEFAULT_SETTINGS.find((item) => item.key === it.key)?.group || 'basic', DEFAULT_SETTINGS.find((item) => item.key === it.key)?.description || null]
      );
    }
  },
};
