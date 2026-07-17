import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface BookshelfRow extends RowDataPacket {
  id: number;
  user_id: number;
  book_id: number;
  chapter_id: number | null;
  read_progress: number;
  created_at: string;
  updated_at: string;
}

export const BookshelfModel = {
  async list(userId: number): Promise<RowDataPacket[]> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT bs.id, bs.user_id, bs.book_id, bs.chapter_id, bs.read_progress,
              bs.created_at, bs.updated_at,
              b.title, b.cover_image, b.author_id, u.nickname AS author_name,
              c.title AS chapter_title
         FROM bookshelves bs
         JOIN books b ON b.id = bs.book_id
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN chapters c ON c.id = bs.chapter_id
        WHERE bs.user_id = ?
        ORDER BY bs.updated_at DESC`,
      [userId]
    );
    return rows;
  },

  async findOne(userId: number, bookId: number): Promise<BookshelfRow | null> {
    const [rows] = await pool.query<BookshelfRow[]>(
      `SELECT id, user_id, book_id, chapter_id, read_progress, created_at, updated_at
         FROM bookshelves WHERE user_id = ? AND book_id = ? LIMIT 1`,
      [userId, bookId]
    );
    return rows[0] || null;
  },

  // add：新增书架记录；重复加入且未传章节时保留原阅读进度。
  async add(userId: number, bookId: number, chapterId?: number, progress?: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `INSERT INTO bookshelves(user_id, book_id, chapter_id, read_progress)
       VALUES (?,?,?,?)
       ON DUPLICATE KEY UPDATE
         chapter_id = COALESCE(VALUES(chapter_id), chapter_id),
         read_progress = CASE
           WHEN VALUES(chapter_id) IS NULL THEN read_progress
           ELSE VALUES(read_progress)
         END`,
      [userId, bookId, chapterId || null, progress ?? 0]
    );
  },

  async remove(userId: number, bookId: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `DELETE FROM bookshelves WHERE user_id = ? AND book_id = ?`,
      [userId, bookId]
    );
  },

  async updateProgress(userId: number, bookId: number, chapterId: number, progress: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `INSERT INTO bookshelves(user_id, book_id, chapter_id, read_progress)
       VALUES (?,?,?,?)
       ON DUPLICATE KEY UPDATE chapter_id = VALUES(chapter_id), read_progress = VALUES(read_progress)`,
      [userId, bookId, chapterId, progress]
    );
  },
};
