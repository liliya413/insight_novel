import { ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export const LoginLogModel = {
  async insert(data: {
    adminId: number | null;
    username: string | null;
    ip: string;
    userAgent: string;
    status: 0 | 1;
    failReason?: string;
  }): Promise<void> {
    await pool.query<ResultSetHeader>(
      `INSERT INTO login_logs(admin_id, username, ip, user_agent, status, fail_reason)
       VALUES (?,?,?,?,?,?)`,
      [data.adminId, data.username, data.ip, data.userAgent, data.status, data.failReason || null]
    );
  },
};
