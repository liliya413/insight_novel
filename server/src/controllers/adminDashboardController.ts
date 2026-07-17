import { Request, Response } from 'express';
import { pool } from '../config/database';
import { RowDataPacket } from 'mysql2';
import { BookModel } from '../models/book';
import { CategoryModel } from '../models/category';
import { VipOrderModel } from '../models/vipOrder';
import { CommentModel } from '../models/comment';
import { ReadHistoryModel } from '../models/readHistory';
import { success } from '../utils/response';

export const adminDashboardController = {
  async stats(_req: Request, res: Response): Promise<void> {
    const [users] = await pool.query<RowDataPacket[]>(`SELECT COUNT(*) AS c FROM users`);
    const [books] = await pool.query<RowDataPacket[]>(`SELECT COUNT(*) AS c FROM books`);
    const [income] = await pool.query<RowDataPacket[]>(
      `SELECT COALESCE(SUM(amount),0) AS s FROM vip_orders WHERE status = 1`
    );
    const [comments] = await pool.query<RowDataPacket[]>(`SELECT COUNT(*) AS c FROM comments`);

    const [usersWeek] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS c FROM users WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)`
    );
    const [booksWeek] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS c FROM books WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)`
    );
    const [incomeWeek] = await pool.query<RowDataPacket[]>(
      `SELECT COALESCE(SUM(amount),0) AS s FROM vip_orders WHERE status = 1 AND paid_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)`
    );
    const [commentsWeek] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS c FROM comments WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)`
    );

    success(res, {
      totalUsers: Number(users[0]?.c ?? 0),
      totalBooks: Number(books[0]?.c ?? 0),
      totalIncome: Number(income[0]?.s ?? 0),
      totalComments: Number(comments[0]?.c ?? 0),
      weekUsers: Number(usersWeek[0]?.c ?? 0),
      weekBooks: Number(booksWeek[0]?.c ?? 0),
      weekIncome: Number(incomeWeek[0]?.s ?? 0),
      weekComments: Number(commentsWeek[0]?.c ?? 0),
    });
  },

  async trend(_req: Request, res: Response): Promise<void> {
    const rows = await ReadHistoryModel.readTrend(30);
    success(res, rows);
  },

  async categoryStats(_req: Request, res: Response): Promise<void> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT c.id, c.name, COUNT(b.id) AS book_count
         FROM categories c LEFT JOIN books b ON b.category_id = c.id
         GROUP BY c.id ORDER BY book_count DESC`
    );
    success(res, rows);
  },

  async hotBooks(_req: Request, res: Response): Promise<void> {
    const list = await BookModel.listRank('view', 5);
    success(res, list);
  },

  async latestUsers(_req: Request, res: Response): Promise<void> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT id, nickname, avatar, role, created_at FROM users ORDER BY id DESC LIMIT 5`
    );
    success(res, rows);
  },

  async incomeTrend(_req: Request, res: Response): Promise<void> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT DATE_FORMAT(paid_at,'%Y-%m') AS month, COALESCE(SUM(amount),0) AS amount
         FROM vip_orders
        WHERE status = 1 AND paid_at >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
        GROUP BY month ORDER BY month ASC`
    );
    success(res, rows);
  },

  async userGrowth(_req: Request, res: Response): Promise<void> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT DATE(created_at) AS date, COUNT(*) AS count
         FROM users WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
         GROUP BY DATE(created_at) ORDER BY date ASC`
    );
    success(res, rows);
  },

  async pendingSummary(_req: Request, res: Response): Promise<void> {
    const cs = await CommentModel.stats();
    const os = await VipOrderModel.statsToday();
    const categories = await CategoryModel.listAll();
    success(res, {
      pendingComments: cs.pending,
      todayOrders: os.orderCount,
      todayIncome: os.amount,
      todayRefunds: os.refundCount,
      categoryCount: categories.length,
    });
  },
};
