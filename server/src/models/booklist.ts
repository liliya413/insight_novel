import { ResultSetHeader, RowDataPacket } from 'mysql2';
import { pool } from '../config/database';
import { BookListItem } from './book';

export interface BooklistRow extends RowDataPacket {
  id: number;
  title: string;
  description: string | null;
  cover_image: string | null;
  type: 'hot' | 'official' | 'user';
  collect_count: number;
  sort_order: number;
  is_active: number;
  created_at: string;
  updated_at: string;
}

export interface BooklistWithBooks extends BooklistRow {
  books: BookListItem[];
}

// BOOKLIST_FIELDS：书单基础字段，统一前后台查询字段。
const BOOKLIST_FIELDS = `id, title, description, cover_image, type, collect_count, sort_order, is_active, created_at, updated_at`;

export const BooklistModel = {
  async ensureTables(): Promise<void> {
    await pool.query(`
      CREATE TABLE IF NOT EXISTS booklists (
        id INT UNSIGNED NOT NULL AUTO_INCREMENT,
        title VARCHAR(100) NOT NULL,
        description VARCHAR(255) DEFAULT NULL,
        cover_image VARCHAR(500) DEFAULT NULL,
        type ENUM('hot','official','user') NOT NULL DEFAULT 'official',
        collect_count INT UNSIGNED NOT NULL DEFAULT 0,
        sort_order INT NOT NULL DEFAULT 0,
        is_active TINYINT(1) NOT NULL DEFAULT 1,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        KEY idx_type (type),
        KEY idx_active_sort (is_active, sort_order)
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='推荐书单表'
    `);
    await pool.query(`
      CREATE TABLE IF NOT EXISTS booklist_books (
        id INT UNSIGNED NOT NULL AUTO_INCREMENT,
        booklist_id INT UNSIGNED NOT NULL,
        book_id INT UNSIGNED NOT NULL,
        sort_order INT NOT NULL DEFAULT 0,
        created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
        PRIMARY KEY (id),
        UNIQUE KEY uk_booklist_book (booklist_id, book_id),
        KEY idx_booklist_sort (booklist_id, sort_order)
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='书单书籍关联表'
    `);
  },

  async list(params: { type?: string; onlyActive?: boolean } = {}): Promise<BooklistWithBooks[]> {
    await this.ensureTables();
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.type) {
      where.push('type = ?');
      args.push(params.type);
    }
    if (params.onlyActive) {
      where.push('is_active = 1');
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<BooklistRow[]>(
      `SELECT ${BOOKLIST_FIELDS} FROM booklists ${w} ORDER BY sort_order ASC, id DESC`,
      args
    );
    const result: BooklistWithBooks[] = [];
    for (const row of rows) {
      result.push({ ...row, books: await this.findBooks(row.id) });
    }
    return result;
  },

  async findById(id: number): Promise<BooklistWithBooks | null> {
    await this.ensureTables();
    const [rows] = await pool.query<BooklistRow[]>(
      `SELECT ${BOOKLIST_FIELDS} FROM booklists WHERE id = ? LIMIT 1`,
      [id]
    );
    if (!rows[0]) return null;
    return { ...rows[0], books: await this.findBooks(id) };
  },

  async findBooks(booklistId: number): Promise<BookListItem[]> {
    const [rows] = await pool.query<BookListItem[]>(
      `SELECT b.id, b.title, b.author_id, b.category_id, b.cover_image, b.description,
              b.word_count, b.chapter_count, b.status, b.is_recommended, b.is_vip,
              b.sort_weight, b.rating, b.view_count, b.like_count, b.created_at, b.updated_at,
              u.nickname AS author_name, c.name AS category_name
         FROM booklist_books bb
         INNER JOIN books b ON b.id = bb.book_id
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
        WHERE bb.booklist_id = ?
        ORDER BY bb.sort_order ASC, bb.id ASC`,
      [booklistId]
    );
    return rows;
  },

  async create(data: {
    title: string;
    description?: string;
    cover_image?: string;
    type?: 'hot' | 'official' | 'user';
    collect_count?: number;
    sort_order?: number;
    is_active?: number;
    book_ids?: number[];
  }): Promise<number> {
    await this.ensureTables();
    const [result] = await pool.query<ResultSetHeader>(
      `INSERT INTO booklists(title, description, cover_image, type, collect_count, sort_order, is_active)
       VALUES (?,?,?,?,?,?,?)`,
      [
        data.title,
        data.description || null,
        data.cover_image || null,
        data.type || 'official',
        data.collect_count ?? 0,
        data.sort_order ?? 0,
        data.is_active ?? 1,
      ]
    );
    await this.replaceBooks(result.insertId, data.book_ids || []);
    return result.insertId;
  },

  async update(id: number, data: Partial<BooklistRow> & { book_ids?: number[] }): Promise<void> {
    await this.ensureTables();
    const fields: string[] = [];
    const params: unknown[] = [];
    for (const key of ['title', 'description', 'cover_image', 'type', 'collect_count', 'sort_order', 'is_active']) {
      if (data[key as keyof BooklistRow] === undefined) continue;
      fields.push(`${key} = ?`);
      params.push(data[key as keyof BooklistRow]);
    }
    if (fields.length) {
      params.push(id);
      await pool.query<ResultSetHeader>(`UPDATE booklists SET ${fields.join(', ')} WHERE id = ?`, params);
    }
    if (Array.isArray(data.book_ids)) {
      await this.replaceBooks(id, data.book_ids);
    }
  },

  async setActive(id: number, isActive: 0 | 1): Promise<void> {
    await this.ensureTables();
    await pool.query<ResultSetHeader>(`UPDATE booklists SET is_active = ? WHERE id = ?`, [isActive, id]);
  },

  async deleteById(id: number): Promise<void> {
    await this.ensureTables();
    await pool.query<ResultSetHeader>(`DELETE FROM booklist_books WHERE booklist_id = ?`, [id]);
    await pool.query<ResultSetHeader>(`DELETE FROM booklists WHERE id = ?`, [id]);
  },

  async replaceBooks(booklistId: number, bookIds: number[]): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM booklist_books WHERE booklist_id = ?`, [booklistId]);
    for (const [index, bookId] of bookIds.entries()) {
      await pool.query<ResultSetHeader>(
        `INSERT IGNORE INTO booklist_books(booklist_id, book_id, sort_order) VALUES (?,?,?)`,
        [booklistId, bookId, index]
      );
    }
  },
};
