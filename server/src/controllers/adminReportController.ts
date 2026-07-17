import { Request, Response } from 'express';
import { pool } from '../config/database';
import { RowDataPacket } from 'mysql2';
import * as XLSX from 'xlsx';
import { success } from '../utils/response';

function getRange(req: Request): { start: string; end: string } {
  const start = (req.query.start as string) || '';
  const end = (req.query.end as string) || '';
  return { start, end };
}

function buildDateFilter(field: string, start: string, end: string): { sql: string; args: unknown[] } {
  const args: unknown[] = [];
  let sql = '';
  if (start) {
    sql += ` AND ${field} >= ?`;
    args.push(start);
  }
  if (end) {
    sql += ` AND ${field} <= ?`;
    args.push(end);
  }
  return { sql, args };
}

export const adminReportController = {
  async users(req: Request, res: Response): Promise<void> {
    const { start, end } = getRange(req);
    const f = buildDateFilter('created_at', start, end);
    const [reg] = await pool.query<RowDataPacket[]>(
      `SELECT DATE(created_at) AS date, COUNT(*) AS count
         FROM users WHERE 1=1 ${f.sql}
         GROUP BY DATE(created_at) ORDER BY date ASC`,
      f.args
    );
    const [vipConv] = await pool.query<RowDataPacket[]>(
      `SELECT
         (SELECT COUNT(*) FROM users) AS total,
         (SELECT COUNT(*) FROM users WHERE vip_expire_time > NOW()) AS vip`
    );
    success(res, {
      register: reg,
      vipConversion: vipConv[0],
    });
  },

  async content(req: Request, res: Response): Promise<void> {
    const [topBooks] = await pool.query<RowDataPacket[]>(
      `SELECT b.id, b.title, b.view_count, c.name AS category_name
         FROM books b LEFT JOIN categories c ON c.id = b.category_id
         ORDER BY b.view_count DESC LIMIT 10`
    );
    const [byCategory] = await pool.query<RowDataPacket[]>(
      `SELECT c.name, COUNT(b.id) AS book_count, COALESCE(SUM(b.view_count),0) AS view_count
         FROM categories c LEFT JOIN books b ON b.category_id = c.id
         GROUP BY c.id ORDER BY view_count DESC`
    );
    success(res, { topBooks, byCategory });
  },

  async income(req: Request, res: Response): Promise<void> {
    const { start, end } = getRange(req);
    const f = buildDateFilter('paid_at', start, end);
    const [daily] = await pool.query<RowDataPacket[]>(
      `SELECT DATE(paid_at) AS date,
              COUNT(*) AS order_count,
              COALESCE(SUM(amount),0) AS amount
         FROM vip_orders WHERE status = 1 ${f.sql}
         GROUP BY DATE(paid_at) ORDER BY date ASC`,
      f.args
    );
    const [refund] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS refund_count, COALESCE(SUM(amount),0) AS refund_amount
         FROM vip_orders WHERE status = 2`
    );
    success(res, { daily, refund: refund[0] });
  },

  async exportExcel(req: Request, res: Response): Promise<void> {
    const type = (req.query.type as string) || 'users';
    const { start, end } = getRange(req);

    let rows: RowDataPacket[] = [];
    let sheetName = 'data';
    if (type === 'income') {
      const f = buildDateFilter('paid_at', start, end);
      const [r] = await pool.query<RowDataPacket[]>(
        `SELECT order_no, plan_type, amount, status, paid_at, expire_at
           FROM vip_orders WHERE 1=1 ${f.sql} ORDER BY id DESC`,
        f.args
      );
      rows = r;
      sheetName = 'income';
    } else if (type === 'content') {
      const [r] = await pool.query<RowDataPacket[]>(
        `SELECT b.id, b.title, b.view_count, b.like_count, c.name AS category, b.status
           FROM books b LEFT JOIN categories c ON c.id = b.category_id
           ORDER BY b.view_count DESC`
      );
      rows = r;
      sheetName = 'content';
    } else {
      const f = buildDateFilter('created_at', start, end);
      const [r] = await pool.query<RowDataPacket[]>(
        `SELECT id, nickname, phone, role, status, vip_expire_time, total_consumption, created_at
           FROM users WHERE 1=1 ${f.sql} ORDER BY id DESC`,
        f.args
      );
      rows = r;
      sheetName = 'users';
    }

    const ws = XLSX.utils.json_to_sheet(rows);
    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, sheetName);
    const buf = XLSX.write(wb, { type: 'buffer', bookType: 'xlsx' }) as Buffer;
    res.setHeader('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    res.setHeader('Content-Disposition', `attachment; filename=${sheetName}-${Date.now()}.xlsx`);
    res.end(buf);
  },
};
