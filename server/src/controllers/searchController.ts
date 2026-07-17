import { Request, Response } from 'express';
import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';
import { BookModel } from '../models/book';
import { SystemSettingsModel } from '../models/systemSettings';
import { success, paginate, getPagination } from '../utils/response';

// SEARCH_HISTORY_LIMIT：每个用户保留的最近搜索词数量。
const SEARCH_HISTORY_LIMIT = 20;

// ensureSearchHistoryTable：创建搜索历史表，兼容旧库直接升级运行。
async function ensureSearchHistoryTable(): Promise<void> {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS search_history (
      id INT UNSIGNED NOT NULL AUTO_INCREMENT,
      user_id INT UNSIGNED NOT NULL,
      keyword VARCHAR(100) NOT NULL,
      created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
      updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (id),
      UNIQUE KEY uk_user_keyword (user_id, keyword),
      KEY idx_user_updated (user_id, updated_at)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户搜索历史'
  `);
}

// recordSearchKeyword：记录用户搜索词，重复搜索时更新到最新位置。
async function recordSearchKeyword(userId: number, keyword: string): Promise<void> {
  const safeKeyword = keyword.trim().slice(0, 100);
  if (!safeKeyword) return;
  await ensureSearchHistoryTable();
  await pool.query<ResultSetHeader>(
    `INSERT INTO search_history(user_id, keyword) VALUES (?,?)
     ON DUPLICATE KEY UPDATE updated_at = NOW()`,
    [userId, safeKeyword]
  );
  await pool.query<ResultSetHeader>(
    `DELETE FROM search_history
      WHERE user_id = ?
        AND id NOT IN (
          SELECT id FROM (
            SELECT id FROM search_history WHERE user_id = ? ORDER BY updated_at DESC LIMIT ?
          ) latest
        )`,
    [userId, userId, SEARCH_HISTORY_LIMIT]
  );
}

// listSearchHistory：读取用户最近搜索词。
async function listSearchHistory(userId: number): Promise<string[]> {
  await ensureSearchHistoryTable();
  const [rows] = await pool.query<RowDataPacket[]>(
    `SELECT keyword FROM search_history WHERE user_id = ? ORDER BY updated_at DESC LIMIT ?`,
    [userId, SEARCH_HISTORY_LIMIT]
  );
  return rows.map((row) => String(row.keyword));
}

// clearSearchHistory：清空用户搜索历史。
async function clearSearchHistory(userId: number): Promise<void> {
  await ensureSearchHistoryTable();
  await pool.query<ResultSetHeader>(`DELETE FROM search_history WHERE user_id = ?`, [userId]);
}

// getHotKeywords：从后台系统设置读取热门搜索词，未配置时使用默认词兜底。
async function getHotKeywords(): Promise<string[]> {
  const value = await SystemSettingsModel.getValue('hot_search_keywords');
  const list = String(value || '')
    .split(',')
    .map((item) => item.trim())
    .filter(Boolean);
  return list.length ? list : ['玄幻', '修仙', '都市', '系统', '重生', '末日', '女频', '完本'];
}

export const searchController = {
  async search(req: Request, res: Response): Promise<void> {
    const q = (req.query.q as string) || '';
    const { current, pageSize, offset } = getPagination(req.query);
    if (req.user && q) {
      await recordSearchKeyword(req.user.id, q);
    }
    const { list, total } = await BookModel.list({ keyword: q, offset, pageSize });
    paginate(res, list, { current, pageSize, total });
  },

  async hot(_req: Request, res: Response): Promise<void> {
    success(res, await getHotKeywords());
  },

  async history(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      success(res, []);
      return;
    }
    success(res, await listSearchHistory(req.user.id));
  },

  async clearHistory(req: Request, res: Response): Promise<void> {
    if (req.user) await clearSearchHistory(req.user.id);
    success(res, null, '已清空');
  },
};
