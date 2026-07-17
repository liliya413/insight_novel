import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface CategoryRow extends RowDataPacket {
  id: number;
  name: string;
  icon: string | null;
  book_count: number;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export const CategoryModel = {
  async listAll(): Promise<CategoryRow[]> {
    const [rows] = await pool.query<CategoryRow[]>(
      `SELECT id, name, icon, book_count, sort_order, created_at, updated_at
         FROM categories ORDER BY sort_order ASC, id ASC`
    );
    return rows;
  },

  async findById(id: number): Promise<CategoryRow | null> {
    const [rows] = await pool.query<CategoryRow[]>(
      `SELECT id, name, icon, book_count, sort_order, created_at, updated_at
         FROM categories WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async create(data: { name: string; icon?: string; sort_order?: number }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO categories(name, icon, sort_order) VALUES (?,?,?)`,
      [data.name, data.icon || null, data.sort_order ?? 0]
    );
    return r.insertId;
  },

  async update(id: number, data: { name?: string; icon?: string; sort_order?: number }): Promise<void> {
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
      `UPDATE categories SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM categories WHERE id = ?`, [id]);
  },

  async batchSort(items: Array<{ id: number; sort_order: number }>): Promise<void> {
    for (const it of items) {
      await pool.query<ResultSetHeader>(
        `UPDATE categories SET sort_order = ? WHERE id = ?`,
        [it.sort_order, it.id]
      );
    }
  },

  async refreshBookCount(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE categories SET book_count = (SELECT COUNT(*) FROM books WHERE category_id = ?) WHERE id = ?`,
      [id, id]
    );
  },
};
