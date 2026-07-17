import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface BookRow extends RowDataPacket {
  id: number;
  title: string;
  author_id: number;
  category_id: number;
  cover_image: string | null;
  description: string | null;
  word_count: number;
  chapter_count: number;
  status: 'serializing' | 'completed' | 'paused';
  is_recommended: number;
  is_vip: number;
  sort_weight: number;
  rating: string;
  view_count: number;
  like_count: number;
  created_at: string;
  updated_at: string;
}

export interface BookListItem extends BookRow {
  author_name: string | null;
  author_username?: string | null;
  category_name: string | null;
}

const BOOK_FIELDS = `b.id, b.title, b.author_id, b.category_id, b.cover_image, b.description,
  b.word_count, b.chapter_count, b.status, b.is_recommended, b.is_vip, b.sort_weight,
  b.rating, b.view_count, b.like_count, b.created_at, b.updated_at`;

export const BookModel = {
  async findById(id: number): Promise<BookRow | null> {
    const [rows] = await pool.query<BookRow[]>(
      `SELECT ${BOOK_FIELDS}, u.username AS author_username
         FROM books b
         LEFT JOIN users u ON u.id = b.author_id
        WHERE b.id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async list(params: {
    keyword?: string;
    authorKeyword?: string;
    categoryId?: number;
    status?: BookRow['status'];
    isRecommended?: 0 | 1;
    wordCountMin?: number;
    wordCountMax?: number;
    offset: number;
    pageSize: number;
    orderBy?: 'view_count' | 'created_at' | 'sort_weight' | 'rating';
  }): Promise<{ list: BookListItem[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.keyword) {
      where.push('b.title LIKE ?');
      args.push(`%${params.keyword}%`);
    }
    if (params.authorKeyword) {
      where.push('(u.nickname LIKE ? OR u.username LIKE ?)');
      args.push(`%${params.authorKeyword}%`, `%${params.authorKeyword}%`);
    }
    if (params.categoryId) {
      where.push('b.category_id = ?');
      args.push(params.categoryId);
    }
    if (params.status) {
      where.push('b.status = ?');
      args.push(params.status);
    }
    if (params.isRecommended !== undefined) {
      where.push('b.is_recommended = ?');
      args.push(params.isRecommended);
    }
    if (params.wordCountMin !== undefined) {
      where.push('b.word_count >= ?');
      args.push(params.wordCountMin);
    }
    if (params.wordCountMax !== undefined) {
      where.push('b.word_count <= ?');
      args.push(params.wordCountMax);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const order = params.orderBy || 'created_at';

    const [rows] = await pool.query<BookListItem[]>(
      `SELECT ${BOOK_FIELDS}, u.nickname AS author_name, c.name AS category_name
         FROM books b
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
         ${w}
         ORDER BY b.${order} DESC, b.id DESC
         LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM books b
         LEFT JOIN users u ON u.id = b.author_id
         ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async listRecommended(limit = 6): Promise<BookListItem[]> {
    const [rows] = await pool.query<BookListItem[]>(
      `SELECT ${BOOK_FIELDS}, u.nickname AS author_name, c.name AS category_name
         FROM books b
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
         WHERE b.is_recommended = 1
         ORDER BY b.sort_weight DESC, b.id DESC
         LIMIT ?`,
      [limit]
    );
    return rows;
  },

  async listRank(type: 'view' | 'rating' | 'new' | 'completed' = 'view', limit = 20): Promise<BookListItem[]> {
    const orderBy =
      type === 'rating' ? 'b.rating' : type === 'new' ? 'b.created_at' : 'b.view_count';
    const where = type === 'completed' ? 'WHERE b.status = ?' : '';
    const args = type === 'completed' ? ['completed', limit] : [limit];
    const [rows] = await pool.query<BookListItem[]>(
      `SELECT ${BOOK_FIELDS}, u.nickname AS author_name, c.name AS category_name
         FROM books b
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
         ${where}
         ORDER BY ${orderBy} DESC, b.id DESC
         LIMIT ?`,
      args
    );
    return rows;
  },

  async create(data: {
    title: string;
    author_id: number;
    category_id: number;
    cover_image?: string;
    description?: string;
    status?: BookRow['status'];
    is_recommended?: 0 | 1;
    is_vip?: 0 | 1;
    sort_weight?: number;
  }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO books(title, author_id, category_id, cover_image, description,
         status, is_recommended, is_vip, sort_weight)
       VALUES (?,?,?,?,?,?,?,?,?)`,
      [
        data.title,
        data.author_id,
        data.category_id,
        data.cover_image || null,
        data.description || null,
        data.status || 'serializing',
        data.is_recommended ?? 0,
        data.is_vip ?? 0,
        data.sort_weight ?? 0,
      ]
    );
    return r.insertId;
  },

  async update(id: number, data: Partial<Omit<BookRow, 'id' | 'created_at' | 'updated_at' | 'view_count' | 'like_count' | 'word_count' | 'chapter_count' | 'rating'>>): Promise<void> {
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
      `UPDATE books SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async setRecommended(id: number, isRecommended: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE books SET is_recommended = ? WHERE id = ?`,
      [isRecommended, id]
    );
  },

  async setStatus(id: number, status: BookRow['status']): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE books SET status = ? WHERE id = ?`, [status, id]);
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM books WHERE id = ?`, [id]);
  },

  async incrementView(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE books SET view_count = view_count + 1 WHERE id = ?`,
      [id]
    );
  },

  async refreshChapterStats(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE books b
          SET chapter_count = (SELECT COUNT(*) FROM chapters WHERE book_id = b.id),
              word_count    = (SELECT COALESCE(SUM(word_count),0) FROM chapters WHERE book_id = b.id)
        WHERE b.id = ?`,
      [id]
    );
  },

  async listByAuthor(authorId: number): Promise<BookListItem[]> {
    const [rows] = await pool.query<BookListItem[]>(
      `SELECT ${BOOK_FIELDS}, u.nickname AS author_name, c.name AS category_name
         FROM books b
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
        WHERE b.author_id = ?
        ORDER BY b.id DESC`,
      [authorId]
    );
    return rows;
  },
};
