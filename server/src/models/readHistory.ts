import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export const ReadHistoryModel = {
  // insert：记录一次章节阅读历史。
  async insert(data: { user_id: number; book_id: number; chapter_id?: number; read_time?: number }): Promise<void> {
    await pool.query<ResultSetHeader>(
      `INSERT INTO read_history(user_id, book_id, chapter_id, read_time) VALUES (?,?,?,?)`,
      [data.user_id, data.book_id, data.chapter_id || null, data.read_time ?? 0]
    );
  },

  // listByUser：读取用户全部阅读历史，后台用户详情页使用。
  async listByUser(userId: number): Promise<RowDataPacket[]> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT rh.id, rh.user_id, rh.book_id, rh.chapter_id, rh.read_time, rh.created_at,
              b.title, b.cover_image, c.title AS chapter_title
         FROM read_history rh
         JOIN books b ON b.id = rh.book_id
         LEFT JOIN chapters c ON c.id = rh.chapter_id
        WHERE rh.user_id = ?
        ORDER BY rh.created_at DESC LIMIT 100`,
      [userId]
    );
    return rows;
  },

  // listLatestByUser：按小说去重读取最新阅读历史，供小程序阅读历史页使用。
  async listLatestByUser(userId: number): Promise<RowDataPacket[]> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT rh.id, rh.user_id, rh.book_id, rh.chapter_id, rh.read_time, rh.created_at,
              b.title, b.cover_image, b.author_id, u.nickname AS author_name,
              c.title AS chapter_title
         FROM read_history rh
         INNER JOIN (
           SELECT book_id, MAX(id) AS latest_id
             FROM read_history
            WHERE user_id = ?
            GROUP BY book_id
         ) latest ON latest.latest_id = rh.id
         JOIN books b ON b.id = rh.book_id
         LEFT JOIN users u ON u.id = b.author_id
         LEFT JOIN chapters c ON c.id = rh.chapter_id
        ORDER BY rh.created_at DESC LIMIT 100`,
      [userId]
    );
    return rows;
  },

  // clearByUser：清空指定用户的阅读历史。
  async clearByUser(userId: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM read_history WHERE user_id = ?`, [userId]);
  },

  // readTrend：统计最近若干天的阅读趋势，后台数据看板使用。
  async readTrend(days = 30): Promise<RowDataPacket[]> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT DATE(created_at) AS date, COUNT(*) AS count
         FROM read_history
        WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL ? DAY)
        GROUP BY DATE(created_at) ORDER BY date ASC`,
      [days]
    );
    return rows;
  },
};
