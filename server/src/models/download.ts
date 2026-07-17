import { ResultSetHeader, RowDataPacket } from 'mysql2';
import { pool } from '../config/database';

// DownloadTaskRow：离线下载任务表的数据库行结构。
export interface DownloadTaskRow extends RowDataPacket {
  id: number;
  user_id: number;
  book_id: number;
  chapter_id: number | null;
  status: 'pending' | 'ready' | 'failed';
  created_at: string;
  updated_at: string;
}

// DownloadTaskItem：小程序下载管理页需要展示的聚合字段。
export interface DownloadTaskItem extends DownloadTaskRow {
  book_title: string;
  cover_image: string | null;
  chapter_title: string | null;
  word_count: number | null;
}

// ensureDownloadTable：创建离线下载任务表。
async function ensureDownloadTable(): Promise<void> {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS download_tasks (
      id INT UNSIGNED NOT NULL AUTO_INCREMENT,
      user_id INT UNSIGNED NOT NULL,
      book_id INT UNSIGNED NOT NULL,
      chapter_id INT UNSIGNED DEFAULT NULL,
      status ENUM('pending','ready','failed') NOT NULL DEFAULT 'ready',
      created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
      updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
      PRIMARY KEY (id),
      UNIQUE KEY uk_user_chapter (user_id, chapter_id),
      KEY idx_user_book (user_id, book_id),
      KEY idx_status (status)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='离线下载任务表'
  `);
}

export const DownloadModel = {
  // list：读取当前用户的离线下载任务。
  async list(userId: number): Promise<DownloadTaskItem[]> {
    await ensureDownloadTable();
    const [rows] = await pool.query<DownloadTaskItem[]>(
      `SELECT d.id, d.user_id, d.book_id, d.chapter_id, d.status, d.created_at, d.updated_at,
              b.title AS book_title, b.cover_image,
              c.title AS chapter_title, c.word_count
         FROM download_tasks d
         JOIN books b ON b.id = d.book_id
         LEFT JOIN chapters c ON c.id = d.chapter_id
        WHERE d.user_id = ?
        ORDER BY d.updated_at DESC, d.id DESC`,
      [userId]
    );
    return rows;
  },

  // addMany：批量写入章节下载任务，重复任务保持幂等并刷新状态。
  async addMany(userId: number, bookId: number, chapterIds: number[]): Promise<number> {
    await ensureDownloadTable();
    let count = 0;
    for (const chapterId of chapterIds) {
      const [result] = await pool.query<ResultSetHeader>(
        `INSERT INTO download_tasks(user_id, book_id, chapter_id, status)
         VALUES (?,?,?,'ready')
         ON DUPLICATE KEY UPDATE status = 'ready', updated_at = CURRENT_TIMESTAMP`,
        [userId, bookId, chapterId]
      );
      if (result.affectedRows) count += 1;
    }
    return count;
  },

  // remove：删除单条下载任务。
  async remove(userId: number, id: number): Promise<void> {
    await ensureDownloadTable();
    await pool.query<ResultSetHeader>(
      `DELETE FROM download_tasks WHERE id = ? AND user_id = ?`,
      [id, userId]
    );
  },

  // clear：清空当前用户全部下载任务。
  async clear(userId: number): Promise<void> {
    await ensureDownloadTable();
    await pool.query<ResultSetHeader>(`DELETE FROM download_tasks WHERE user_id = ?`, [userId]);
  },
};
