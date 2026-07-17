import { RowDataPacket } from 'mysql2';
import { pool } from '../config/database';

export const AdminLogModel = {
  async list(params: {
    adminId?: number;
    action?: string;
    module?: string;
    startDate?: string;
    endDate?: string;
    offset: number;
    pageSize: number;
  }): Promise<{ list: RowDataPacket[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.adminId) {
      where.push('al.admin_id = ?');
      args.push(params.adminId);
    }
    if (params.action) {
      where.push('al.action = ?');
      args.push(params.action);
    }
    if (params.module) {
      where.push('al.module = ?');
      args.push(params.module);
    }
    if (params.startDate) {
      where.push('al.created_at >= ?');
      args.push(params.startDate);
    }
    if (params.endDate) {
      where.push('al.created_at <= ?');
      args.push(params.endDate);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT al.id, al.admin_id, al.action, al.module, al.description, al.target_type,
              al.target_id, al.ip, al.user_agent, al.created_at, a.username AS admin_username
         FROM admin_logs al LEFT JOIN admins a ON a.id = al.admin_id
         ${w}
         ORDER BY al.id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM admin_logs al ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async listLogin(params: { adminId?: number; offset: number; pageSize: number }): Promise<{ list: RowDataPacket[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.adminId) {
      where.push('admin_id = ?');
      args.push(params.adminId);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT id, admin_id, username, ip, user_agent, status, fail_reason, created_at
         FROM login_logs ${w}
         ORDER BY id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM login_logs ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },
};
