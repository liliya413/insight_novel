import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface TagRow extends RowDataPacket {
  id: number;
  name: string;
  color: string | null;
  is_hot: number;
  book_count: number;
  sort_order: number;
  created_at: string;
}

export const TagModel = {
  async listAll(): Promise<TagRow[]> {
    const [rows] = await pool.query<TagRow[]>(
      `SELECT id, name, color, is_hot, book_count, sort_order, created_at
         FROM tags ORDER BY sort_order ASC, id ASC`
    );
    return rows;
  },

  async listHot(): Promise<TagRow[]> {
    const [rows] = await pool.query<TagRow[]>(
      `SELECT id, name, color, is_hot, book_count, sort_order, created_at
         FROM tags WHERE is_hot = 1 ORDER BY sort_order ASC, id ASC`
    );
    return rows;
  },

  async findById(id: number): Promise<TagRow | null> {
    const [rows] = await pool.query<TagRow[]>(
      `SELECT id, name, color, is_hot, book_count, sort_order, created_at
         FROM tags WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async create(data: { name: string; color?: string; is_hot?: 0 | 1; sort_order?: number }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO tags(name, color, is_hot, sort_order) VALUES (?,?,?,?)`,
      [data.name, data.color || null, data.is_hot ?? 0, data.sort_order ?? 0]
    );
    return r.insertId;
  },

  async update(id: number, data: { name?: string; color?: string; is_hot?: 0 | 1; sort_order?: number }): Promise<void> {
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
      `UPDATE tags SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async setHot(id: number, isHot: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE tags SET is_hot = ? WHERE id = ?`, [isHot, id]);
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM tags WHERE id = ?`, [id]);
  },
};

export const BookTagModel = {
  async findTagsByBookId(bookId: number): Promise<TagRow[]> {
    const [rows] = await pool.query<TagRow[]>(
      `SELECT t.id, t.name, t.color, t.is_hot, t.book_count, t.sort_order, t.created_at
         FROM book_tags bt JOIN tags t ON t.id = bt.tag_id
        WHERE bt.book_id = ?`,
      [bookId]
    );
    return rows;
  },

  async setBookTags(bookId: number, tagIds: number[]): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM book_tags WHERE book_id = ?`, [bookId]);
    if (!tagIds.length) return;
    const values = tagIds.map(() => '(?,?)').join(',');
    const params: unknown[] = [];
    tagIds.forEach((tid) => params.push(bookId, tid));
    await pool.query<ResultSetHeader>(
      `INSERT INTO book_tags(book_id, tag_id) VALUES ${values}`,
      params
    );
  },
};
