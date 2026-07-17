import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface BannerRow extends RowDataPacket {
  id: number;
  title: string | null;
  image_url: string;
  link_type: 'book' | 'external' | 'none';
  link_target: string | null;
  book_id: number | null;
  sort_order: number;
  start_time: string | null;
  end_time: string | null;
  is_active: number;
  created_at: string;
  updated_at: string;
}

const BANNER_FIELDS = `id, title, image_url, link_type, link_target, book_id,
  sort_order, start_time, end_time, is_active, created_at, updated_at`;

export const BannerModel = {
  async listActive(): Promise<BannerRow[]> {
    const [rows] = await pool.query<BannerRow[]>(
      `SELECT ${BANNER_FIELDS} FROM banners
        WHERE is_active = 1
          AND (start_time IS NULL OR start_time <= NOW())
          AND (end_time IS NULL OR end_time >= NOW())
        ORDER BY sort_order ASC, id DESC`
    );
    return rows;
  },

  async listAll(): Promise<BannerRow[]> {
    const [rows] = await pool.query<BannerRow[]>(
      `SELECT ${BANNER_FIELDS} FROM banners ORDER BY sort_order ASC, id DESC`
    );
    return rows;
  },

  async findById(id: number): Promise<BannerRow | null> {
    const [rows] = await pool.query<BannerRow[]>(
      `SELECT ${BANNER_FIELDS} FROM banners WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async create(data: {
    title?: string;
    image_url: string;
    link_type?: BannerRow['link_type'];
    link_target?: string;
    book_id?: number;
    sort_order?: number;
    start_time?: string | null;
    end_time?: string | null;
    is_active?: 0 | 1;
  }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO banners(title, image_url, link_type, link_target, book_id, sort_order, start_time, end_time, is_active)
       VALUES (?,?,?,?,?,?,?,?,?)`,
      [
        data.title || null,
        data.image_url,
        data.link_type || 'none',
        data.link_target || null,
        data.book_id || null,
        data.sort_order ?? 0,
        data.start_time || null,
        data.end_time || null,
        data.is_active ?? 1,
      ]
    );
    return r.insertId;
  },

  async update(id: number, data: Partial<Omit<BannerRow, 'id' | 'created_at' | 'updated_at'>>): Promise<void> {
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
      `UPDATE banners SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async setActive(id: number, isActive: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE banners SET is_active = ? WHERE id = ?`, [isActive, id]);
  },

  async batchSort(items: Array<{ id: number; sort_order: number }>): Promise<void> {
    for (const it of items) {
      await pool.query<ResultSetHeader>(
        `UPDATE banners SET sort_order = ? WHERE id = ?`,
        [it.sort_order, it.id]
      );
    }
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM banners WHERE id = ?`, [id]);
  },
};
