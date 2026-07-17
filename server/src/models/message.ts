import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface MessageRow extends RowDataPacket {
  id: number;
  user_id: number;
  notice_id: number | null;
  type: 'system' | 'interaction' | 'subscription';
  title: string;
  content: string | null;
  is_read: number;
  created_at: string;
}

const MSG_FIELDS = `id, user_id, notice_id, type, title, content, is_read, created_at`;

export const MessageModel = {
  // createForUser：给单个用户写入一条站内消息。
  async createForUser(data: { userId: number; type: MessageRow['type']; title: string; content?: string | null; noticeId?: number | null }): Promise<void> {
    await pool.query<ResultSetHeader>(
      `INSERT INTO messages(user_id, notice_id, type, title, content) VALUES (?,?,?,?,?)`,
      [data.userId, data.noticeId || null, data.type, data.title, data.content || null]
    );
  },

  async listByUser(userId: number, params: { offset: number; pageSize: number }): Promise<{ list: MessageRow[]; total: number }> {
    const [rows] = await pool.query<MessageRow[]>(
      `SELECT ${MSG_FIELDS} FROM messages WHERE user_id = ?
        ORDER BY id DESC LIMIT ? OFFSET ?`,
      [userId, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM messages WHERE user_id = ?`,
      [userId]
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async unreadCount(userId: number): Promise<number> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS c FROM messages WHERE user_id = ? AND is_read = 0`,
      [userId]
    );
    return Number(rows[0]?.c ?? 0);
  },

  async markRead(id: number, userId: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE messages SET is_read = 1 WHERE id = ? AND user_id = ?`,
      [id, userId]
    );
  },

  async markAllRead(userId: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE messages SET is_read = 1 WHERE user_id = ? AND is_read = 0`,
      [userId]
    );
  },

  async batchInsertByNotice(noticeId: number, userIds: number[], notice: { title: string; content: string | null; type: 'system' | 'interaction' | 'subscription' }): Promise<void> {
    if (!userIds.length) return;
    const BATCH = 1000;
    for (let i = 0; i < userIds.length; i += BATCH) {
      const slice = userIds.slice(i, i + BATCH);
      const values = slice.map(() => '(?,?,?,?,?)').join(',');
      const params: unknown[] = [];
      slice.forEach((uid) => {
        params.push(uid, noticeId, notice.type, notice.title, notice.content);
      });
      await pool.query<ResultSetHeader>(
        `INSERT INTO messages(user_id, notice_id, type, title, content) VALUES ${values}`,
        params
      );
    }
  },

  async deleteByNoticeId(noticeId: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM messages WHERE notice_id = ?`, [noticeId]);
  },
};
