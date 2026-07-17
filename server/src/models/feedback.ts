import { ResultSetHeader, RowDataPacket } from 'mysql2';
import { pool } from '../config/database';

// FeedbackStatus：反馈处理状态。
export type FeedbackStatus = 'pending' | 'processing' | 'resolved' | 'closed';

// FeedbackRow：用户反馈表的数据库行结构。
export interface FeedbackRow extends RowDataPacket {
  id: number;
  user_id: number | null;
  type: string;
  title: string;
  content: string;
  contact: string | null;
  status: FeedbackStatus;
  reply: string | null;
  handler_admin_id: number | null;
  handled_at: string | null;
  created_at: string;
  updated_at: string;
}

// FeedbackListItem：后台反馈列表的聚合展示字段。
export interface FeedbackListItem extends FeedbackRow {
  user_nickname: string | null;
  user_phone: string | null;
  handler_username: string | null;
}

// ensureFeedbackTable：创建帮助与反馈表。
async function ensureFeedbackTable(): Promise<void> {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS feedbacks (
      id INT UNSIGNED NOT NULL AUTO_INCREMENT,
      user_id INT UNSIGNED DEFAULT NULL,
      type VARCHAR(30) NOT NULL DEFAULT 'advice',
      title VARCHAR(100) NOT NULL,
      content TEXT NOT NULL,
      contact VARCHAR(100) DEFAULT NULL,
      status ENUM('pending','processing','resolved','closed') NOT NULL DEFAULT 'pending',
      reply TEXT DEFAULT NULL,
      handler_admin_id INT UNSIGNED DEFAULT NULL,
      handled_at DATETIME DEFAULT NULL,
      created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
      updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (id),
      KEY idx_user_id (user_id),
      KEY idx_status (status),
      KEY idx_created_at (created_at)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户反馈表'
  `);
}

export const FeedbackModel = {
  // create：新增一条用户反馈。
  async create(data: { userId?: number; type?: string; title: string; content: string; contact?: string }): Promise<number> {
    await ensureFeedbackTable();
    const [result] = await pool.query<ResultSetHeader>(
      `INSERT INTO feedbacks(user_id, type, title, content, contact) VALUES (?,?,?,?,?)`,
      [data.userId || null, data.type || 'advice', data.title, data.content, data.contact || null]
    );
    return result.insertId;
  },

  // listByUser：读取当前用户提交过的反馈。
  async listByUser(userId: number): Promise<FeedbackRow[]> {
    await ensureFeedbackTable();
    const [rows] = await pool.query<FeedbackRow[]>(
      `SELECT id, user_id, type, title, content, contact, status, reply, handler_admin_id,
              handled_at, created_at, updated_at
         FROM feedbacks WHERE user_id = ? ORDER BY id DESC`,
      [userId]
    );
    return rows;
  },

  // listForAdmin：后台分页读取反馈列表。
  async listForAdmin(params: {
    status?: FeedbackStatus;
    type?: string;
    keyword?: string;
    offset: number;
    pageSize: number;
  }): Promise<{ list: FeedbackListItem[]; total: number }> {
    await ensureFeedbackTable();
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.status) {
      where.push('f.status = ?');
      args.push(params.status);
    }
    if (params.type) {
      where.push('f.type = ?');
      args.push(params.type);
    }
    if (params.keyword) {
      where.push('(f.title LIKE ? OR f.content LIKE ? OR u.nickname LIKE ? OR u.phone LIKE ?)');
      const keyword = `%${params.keyword}%`;
      args.push(keyword, keyword, keyword, keyword);
    }
    const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<FeedbackListItem[]>(
      `SELECT f.id, f.user_id, f.type, f.title, f.content, f.contact, f.status, f.reply,
              f.handler_admin_id, f.handled_at, f.created_at, f.updated_at,
              u.nickname AS user_nickname, u.phone AS user_phone,
              a.username AS handler_username
         FROM feedbacks f
         LEFT JOIN users u ON u.id = f.user_id
         LEFT JOIN admins a ON a.id = f.handler_admin_id
         ${whereSql}
         ORDER BY f.id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [countRows] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM feedbacks f LEFT JOIN users u ON u.id = f.user_id ${whereSql}`,
      args
    );
    return { list: rows, total: Number(countRows[0]?.total || 0) };
  },

  // updateStatus：后台处理反馈状态和回复内容。
  async updateStatus(id: number, data: { status: FeedbackStatus; reply?: string; adminId?: number }): Promise<void> {
    await ensureFeedbackTable();
    await pool.query<ResultSetHeader>(
      `UPDATE feedbacks
          SET status = ?, reply = ?, handler_admin_id = ?, handled_at = NOW()
        WHERE id = ?`,
      [data.status, data.reply ?? null, data.adminId || null, id]
    );
  },

  // deleteById：后台删除指定反馈。
  async deleteById(id: number): Promise<void> {
    await ensureFeedbackTable();
    await pool.query<ResultSetHeader>(`DELETE FROM feedbacks WHERE id = ?`, [id]);
  },
};
