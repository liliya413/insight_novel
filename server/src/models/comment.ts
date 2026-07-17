import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface CommentRow extends RowDataPacket {
  id: number;
  user_id: number;
  book_id: number;
  content: string;
  rating: number | null;
  status: number;
  audit_admin_id: number | null;
  audit_at: string | null;
  like_count: number;
  created_at: string;
}

export interface CommentMessageRow extends RowDataPacket {
  id: number;
  user_id: number;
  book_id: number;
  content: string;
  status: number;
  book_title: string | null;
}

const COMMENT_FIELDS = `c.id, c.user_id, c.book_id, c.content, c.rating, c.status,
  c.audit_admin_id, c.audit_at, c.like_count, c.created_at`;

export const CommentModel = {
  // listByBook：查询书籍评论；登录用户可以看到自己待审核或未通过的评论。
  async listByBook(bookId: number, params: { offset: number; pageSize: number; viewerUserId?: number }): Promise<{ list: RowDataPacket[]; total: number }> {
    const visibleWhere = params.viewerUserId ? '(c.status = 1 OR c.user_id = ?)' : 'c.status = 1';
    const visibleArgs = params.viewerUserId ? [bookId, params.viewerUserId] : [bookId];
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT ${COMMENT_FIELDS}, u.nickname AS user_nickname, u.avatar AS user_avatar
         FROM comments c JOIN users u ON u.id = c.user_id
        WHERE c.book_id = ? AND ${visibleWhere}
        ORDER BY c.created_at DESC LIMIT ? OFFSET ?`,
      [...visibleArgs, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM comments c WHERE c.book_id = ? AND ${visibleWhere}`,
      visibleArgs
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async listForAdmin(params: {
    bookKeyword?: string;
    status?: 0 | 1 | 2;
    offset: number;
    pageSize: number;
  }): Promise<{ list: RowDataPacket[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.bookKeyword) {
      where.push('b.title LIKE ?');
      args.push(`%${params.bookKeyword}%`);
    }
    if (params.status !== undefined) {
      where.push('c.status = ?');
      args.push(params.status);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT ${COMMENT_FIELDS}, b.title AS book_title, u.nickname AS user_nickname
         FROM comments c
         LEFT JOIN books b ON b.id = c.book_id
         LEFT JOIN users u ON u.id = c.user_id
         ${w}
         ORDER BY c.created_at DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM comments c
         LEFT JOIN books b ON b.id = c.book_id ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async create(data: { user_id: number; book_id: number; content: string; rating?: number; status?: 0 | 1 }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO comments(user_id, book_id, content, rating, status) VALUES (?,?,?,?,?)`,
      [data.user_id, data.book_id, data.content, data.rating || null, data.status ?? 0]
    );
    return r.insertId;
  },

  async audit(id: number, status: 1 | 2, adminId: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE comments SET status = ?, audit_admin_id = ?, audit_at = NOW() WHERE id = ?`,
      [status, adminId, id]
    );
  },

  // findForMessage：读取评论消息通知所需的用户、书籍和内容信息。
  async findForMessage(id: number): Promise<CommentMessageRow | null> {
    const [rows] = await pool.query<CommentMessageRow[]>(
      `SELECT c.id, c.user_id, c.book_id, c.content, c.status, b.title AS book_title
         FROM comments c
         LEFT JOIN books b ON b.id = c.book_id
        WHERE c.id = ?
        LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  // listForMessage：批量读取评论消息通知所需的信息。
  async listForMessage(ids: number[]): Promise<CommentMessageRow[]> {
    if (!ids.length) return [];
    const placeholders = ids.map(() => '?').join(',');
    const [rows] = await pool.query<CommentMessageRow[]>(
      `SELECT c.id, c.user_id, c.book_id, c.content, c.status, b.title AS book_title
         FROM comments c
         LEFT JOIN books b ON b.id = c.book_id
        WHERE c.id IN (${placeholders})`,
      ids
    );
    return rows;
  },

  async batchAudit(ids: number[], status: 1 | 2, adminId: number): Promise<void> {
    if (!ids.length) return;
    const placeholders = ids.map(() => '?').join(',');
    await pool.query<ResultSetHeader>(
      `UPDATE comments SET status = ?, audit_admin_id = ?, audit_at = NOW() WHERE id IN (${placeholders})`,
      [status, adminId, ...ids]
    );
  },

  async deleteById(id: number, userId?: number): Promise<void> {
    if (userId !== undefined) {
      await pool.query<ResultSetHeader>(
        `DELETE FROM comments WHERE id = ? AND user_id = ?`,
        [id, userId]
      );
    } else {
      await pool.query<ResultSetHeader>(`DELETE FROM comments WHERE id = ?`, [id]);
    }
  },

  async incrementLike(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE comments SET like_count = like_count + 1 WHERE id = ?`,
      [id]
    );
  },

  async stats(): Promise<{ pending: number; approved: number; rejected: number }> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT status, COUNT(*) AS c FROM comments GROUP BY status`
    );
    const stats = { pending: 0, approved: 0, rejected: 0 };
    rows.forEach((r) => {
      const s = Number(r.status);
      const c = Number(r.c);
      if (s === 0) stats.pending = c;
      else if (s === 1) stats.approved = c;
      else if (s === 2) stats.rejected = c;
    });
    return stats;
  },

  async listByUser(userId: number): Promise<RowDataPacket[]> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT ${COMMENT_FIELDS}, b.title AS book_title, b.cover_image AS book_cover_image
         FROM comments c LEFT JOIN books b ON b.id = c.book_id
        WHERE c.user_id = ?
        ORDER BY c.created_at DESC LIMIT 100`,
      [userId]
    );
    return rows;
  },
};
