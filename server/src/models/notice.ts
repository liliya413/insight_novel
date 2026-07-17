import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface NoticeRow extends RowDataPacket {
  id: number;
  title: string;
  content: string | null;
  type: 'system' | 'activity' | 'update';
  target: 'all' | 'vip' | 'reader' | 'author';
  status: 'draft' | 'published' | 'recalled';
  publish_at: string | null;
  publisher_admin_id: number | null;
  created_at: string;
  updated_at: string;
}

const NOTICE_FIELDS = `id, title, content, type, target, status, publish_at,
  publisher_admin_id, created_at, updated_at`;

export const NoticeModel = {
  async findById(id: number): Promise<NoticeRow | null> {
    const [rows] = await pool.query<NoticeRow[]>(
      `SELECT ${NOTICE_FIELDS} FROM notices WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async list(params: { offset: number; pageSize: number; status?: NoticeRow['status'] }): Promise<{ list: NoticeRow[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.status) {
      where.push('status = ?');
      args.push(params.status);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<NoticeRow[]>(
      `SELECT ${NOTICE_FIELDS} FROM notices ${w} ORDER BY id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM notices ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async listPublic(params: { offset: number; pageSize: number }): Promise<NoticeRow[]> {
    const [rows] = await pool.query<NoticeRow[]>(
      `SELECT ${NOTICE_FIELDS} FROM notices
        WHERE status = 'published'
        ORDER BY publish_at DESC LIMIT ? OFFSET ?`,
      [params.pageSize, params.offset]
    );
    return rows;
  },

  async create(data: {
    title: string;
    content?: string;
    type?: NoticeRow['type'];
    target?: NoticeRow['target'];
    publisher_admin_id?: number;
  }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO notices(title, content, type, target, status, publisher_admin_id)
       VALUES (?,?,?,?, 'draft', ?)`,
      [
        data.title,
        data.content || null,
        data.type || 'system',
        data.target || 'all',
        data.publisher_admin_id || null,
      ]
    );
    return r.insertId;
  },

  async update(id: number, data: Partial<Pick<NoticeRow, 'title' | 'content' | 'type' | 'target'>>): Promise<void> {
    const fields: string[] = [];
    const params: unknown[] = [];
    for (const [k, v] of Object.entries(data)) {
      if (v === undefined) continue;
      fields.push(`${k} = ?`);
      params.push(v);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(
      `UPDATE notices SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async publish(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE notices SET status = 'published', publish_at = NOW() WHERE id = ?`,
      [id]
    );
  },

  async recall(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE notices SET status = 'recalled' WHERE id = ?`,
      [id]
    );
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM notices WHERE id = ?`, [id]);
  },
};
