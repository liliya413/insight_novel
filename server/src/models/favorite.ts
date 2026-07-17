import { ResultSetHeader, RowDataPacket } from 'mysql2';
import { pool } from '../config/database';

// FavoriteRow：用户收藏表的数据库行结构。
export interface FavoriteRow extends RowDataPacket {
  id: number;
  user_id: number;
  book_id: number;
  created_at: string;
}

// FavoriteListItem：收藏列表展示给小程序的聚合数据。
export interface FavoriteListItem extends FavoriteRow {
  title: string;
  cover_image: string | null;
  author_id: number;
  author_name: string | null;
  category_name: string | null;
  word_count: number;
  chapter_count: number;
  status: string;
  description: string | null;
}

// ensureFavoriteTable：创建收藏表，方便旧库升级后自动补齐功能表。
async function ensureFavoriteTable(): Promise<void> {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS book_favorites (
      id INT UNSIGNED NOT NULL AUTO_INCREMENT,
      user_id INT UNSIGNED NOT NULL,
      book_id INT UNSIGNED NOT NULL,
      created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
      PRIMARY KEY (id),
      UNIQUE KEY uk_user_book (user_id, book_id),
      KEY idx_book_id (book_id),
      KEY idx_created_at (created_at)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收藏表'
  `);
}

export const FavoriteModel = {
  // list：读取当前用户收藏的小说列表。
  async list(userId: number): Promise<FavoriteListItem[]> {
    await ensureFavoriteTable();
    const [rows] = await pool.query<FavoriteListItem[]>(
      `SELECT f.id, f.user_id, f.book_id, f.created_at,
              b.title, b.cover_image, b.author_id, b.word_count, b.chapter_count,
              b.status, b.description,
              u.nickname AS author_name, c.name AS category_name
         FROM book_favorites f
         JOIN books b ON b.id = f.book_id
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN categories c ON c.id = b.category_id
        WHERE f.user_id = ?
        ORDER BY f.created_at DESC`,
      [userId]
    );
    return rows;
  },

  // add：把指定小说加入收藏，重复收藏时保持幂等。
  async add(userId: number, bookId: number): Promise<void> {
    await ensureFavoriteTable();
    await pool.query<ResultSetHeader>(
      `INSERT IGNORE INTO book_favorites(user_id, book_id) VALUES (?,?)`,
      [userId, bookId]
    );
  },

  // remove：取消当前用户对指定小说的收藏。
  async remove(userId: number, bookId: number): Promise<void> {
    await ensureFavoriteTable();
    await pool.query<ResultSetHeader>(
      `DELETE FROM book_favorites WHERE user_id = ? AND book_id = ?`,
      [userId, bookId]
    );
  },

  // isFavorite：判断当前用户是否已经收藏指定小说。
  async isFavorite(userId: number, bookId: number): Promise<boolean> {
    await ensureFavoriteTable();
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT id FROM book_favorites WHERE user_id = ? AND book_id = ? LIMIT 1`,
      [userId, bookId]
    );
    return Boolean(rows[0]);
  },

  // countByUser：统计当前用户收藏数量。
  async countByUser(userId: number): Promise<number> {
    await ensureFavoriteTable();
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM book_favorites WHERE user_id = ?`,
      [userId]
    );
    return Number(rows[0]?.total || 0);
  },
};
