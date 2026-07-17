import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface AdminRow extends RowDataPacket {
  id: number;
  username: string;
  password: string;
  nickname: string | null;
  avatar: string | null;
  role: 'super' | 'normal';
  status: number;
  last_login_at: string | null;
  last_login_ip: string | null;
  created_at: string;
  updated_at: string;
}

export const AdminModel = {
  async findByUsername(username: string): Promise<AdminRow | null> {
    const [rows] = await pool.query<AdminRow[]>(
      `SELECT id, username, password, nickname, avatar, role, status,
              last_login_at, last_login_ip, created_at, updated_at
         FROM admins WHERE username = ? LIMIT 1`,
      [username]
    );
    return rows[0] || null;
  },

  async findById(id: number): Promise<AdminRow | null> {
    const [rows] = await pool.query<AdminRow[]>(
      `SELECT id, username, password, nickname, avatar, role, status,
              last_login_at, last_login_ip, created_at, updated_at
         FROM admins WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async updateLastLogin(id: number, ip: string): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE admins SET last_login_at = NOW(), last_login_ip = ? WHERE id = ?`,
      [ip, id]
    );
  },

  async updatePassword(id: number, hashed: string): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE admins SET password = ? WHERE id = ?`,
      [hashed, id]
    );
  },

  async updateProfile(id: number, data: { nickname?: string; avatar?: string }): Promise<void> {
    const fields: string[] = [];
    const params: unknown[] = [];
    if (data.nickname !== undefined) {
      fields.push('nickname = ?');
      params.push(data.nickname);
    }
    if (data.avatar !== undefined) {
      fields.push('avatar = ?');
      params.push(data.avatar);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(
      `UPDATE admins SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async list(params: {
    keyword?: string;
    offset: number;
    pageSize: number;
  }): Promise<{ list: AdminRow[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.keyword) {
      where.push('(username LIKE ? OR nickname LIKE ?)');
      args.push(`%${params.keyword}%`, `%${params.keyword}%`);
    }
    const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<AdminRow[]>(
      `SELECT id, username, '' AS password, nickname, avatar, role, status,
              last_login_at, last_login_ip, created_at, updated_at
         FROM admins ${whereSql}
         ORDER BY id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM admins ${whereSql}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async create(data: {
    username: string;
    password: string;
    nickname?: string;
    role?: 'super' | 'normal';
  }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO admins(username, password, nickname, role) VALUES (?,?,?,?)`,
      [data.username, data.password, data.nickname || null, data.role || 'normal']
    );
    return r.insertId;
  },

  async setStatus(id: number, status: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE admins SET status = ? WHERE id = ?`, [status, id]);
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM admins WHERE id = ?`, [id]);
  },
};
