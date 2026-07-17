import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { randomUUID } from 'crypto';
import { pool } from '../config/database';
import { FavoriteModel } from './favorite';

export interface UserRow extends RowDataPacket {
  id: number;
  wx_openid: string | null;
  wx_unionid: string | null;
  username: string | null;
  nickname: string | null;
  phone: string | null;
  email: string | null;
  password: string | null;
  avatar: string | null;
  gender: number;
  signature: string | null;
  role: 'reader' | 'author';
  status: number;
  vip_expire_time: string | null;
  total_consumption: string;
  last_login_at: string | null;
  created_at: string;
  updated_at: string;
}

const USER_PUB_FIELDS = `id, wx_openid, username, nickname, phone, email, avatar,
  gender, signature, role, status, vip_expire_time, total_consumption,
  last_login_at, created_at, updated_at`;

export const UserModel = {
  async findById(id: number): Promise<UserRow | null> {
    const [rows] = await pool.query<UserRow[]>(
      `SELECT ${USER_PUB_FIELDS}, password FROM users WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async findByOpenid(openid: string): Promise<UserRow | null> {
    const [rows] = await pool.query<UserRow[]>(
      `SELECT ${USER_PUB_FIELDS}, password FROM users WHERE wx_openid = ? LIMIT 1`,
      [openid]
    );
    return rows[0] || null;
  },

  async findByPhone(phone: string): Promise<UserRow | null> {
    const [rows] = await pool.query<UserRow[]>(
      `SELECT ${USER_PUB_FIELDS}, password FROM users WHERE phone = ? LIMIT 1`,
      [phone]
    );
    return rows[0] || null;
  },

  async findByUsername(username: string): Promise<UserRow | null> {
    const [rows] = await pool.query<UserRow[]>(
      `SELECT ${USER_PUB_FIELDS}, password FROM users WHERE username = ? LIMIT 1`,
      [username]
    );
    return rows[0] || null;
  },

  async createWxUser(data: { openid: string; unionid?: string; nickname?: string; avatar?: string }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO users(wx_openid, wx_unionid, nickname, avatar) VALUES (?,?,?,?)`,
      [data.openid, data.unionid || null, data.nickname || '微信用户', data.avatar || null]
    );
    return r.insertId;
  },

  async createPhoneUser(data: { phone: string; password: string; nickname?: string }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO users(phone, password, nickname) VALUES (?,?,?)`,
      [data.phone, data.password, data.nickname || data.phone]
    );
    return r.insertId;
  },

  async createAutoAuthor(): Promise<number> {
    // authorUuid：后台新增小说时生成的作者唯一标识，用于 username 保证不需要人工填写作者 ID。
    const authorUuid = randomUUID();
    // nickname：自动作者在后台列表中展示的昵称，保留 UUID 前缀便于识别来源。
    const nickname = `作者-${authorUuid.slice(0, 8)}`;
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO users(username, nickname, role, status) VALUES (?,?,?,?)`,
      [`author_${authorUuid}`, nickname, 'author', 1]
    );
    return r.insertId;
  },

  async findOrCreateAuthorByUsername(username: string): Promise<number> {
    // normalizedUsername：后台小说表单传入的作者 username，统一去掉首尾空格。
    const normalizedUsername = username.trim();
    const user = await this.findByUsername(normalizedUsername);
    if (user) {
      if (user.role !== 'author') {
        await this.setRole(user.id, 'author');
      }
      return user.id;
    }
    // nickname：新建作者时默认与 username 保持一致，方便后台作者列表检索。
    const nickname = normalizedUsername;
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO users(username, nickname, role, status) VALUES (?,?,?,?)`,
      [normalizedUsername, nickname, 'author', 1]
    );
    return r.insertId;
  },

  async updateLastLogin(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE users SET last_login_at = NOW() WHERE id = ?`, [id]);
  },

  async updateProfile(id: number, data: Partial<Pick<UserRow, 'nickname' | 'avatar' | 'gender' | 'signature' | 'email'>>): Promise<void> {
    const fields: string[] = [];
    const params: unknown[] = [];
    for (const [k, v] of Object.entries(data)) {
      if (v === undefined) continue;
      fields.push(`${k} = ?`);
      params.push(v);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(`UPDATE users SET ${fields.join(', ')} WHERE id = ?`, params);
  },

  async getCenterStats(id: number): Promise<{ shelfCount: number; favoriteCount: number; historyCount: number; commentCount: number; unreadCount: number }> {
    await FavoriteModel.countByUser(id);
    // rows：聚合用户中心需要展示的阅读、互动和消息统计。
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT
        (SELECT COUNT(*) FROM bookshelves WHERE user_id = ?) AS shelfCount,
        (SELECT COUNT(*) FROM book_favorites WHERE user_id = ?) AS favoriteCount,
        (SELECT COUNT(DISTINCT book_id) FROM read_history WHERE user_id = ?) AS historyCount,
        (SELECT COUNT(*) FROM comments WHERE user_id = ?) AS commentCount,
        (SELECT COUNT(*) FROM messages WHERE user_id = ? AND is_read = 0) AS unreadCount`,
      [id, id, id, id, id]
    );
    // stat：数据库返回的第一行统计结果。
    const stat = rows[0] || {};
    return {
      shelfCount: Number(stat.shelfCount || 0),
      favoriteCount: Number(stat.favoriteCount || 0),
      historyCount: Number(stat.historyCount || 0),
      commentCount: Number(stat.commentCount || 0),
      unreadCount: Number(stat.unreadCount || 0),
    };
  },

  async updateByAdmin(id: number, data: Partial<Pick<UserRow, 'nickname' | 'phone' | 'email' | 'avatar' | 'gender' | 'signature' | 'role' | 'status'>>): Promise<void> {
    // fields：后台允许修改的用户字段，避免请求体透传更新敏感字段。
    const fields: string[] = [];
    // params：与 fields 顺序对应的 SQL 参数，统一走参数化查询。
    const params: unknown[] = [];
    for (const [k, v] of Object.entries(data)) {
      if (v === undefined) continue;
      fields.push(`${k} = ?`);
      params.push(v);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(`UPDATE users SET ${fields.join(', ')} WHERE id = ?`, params);
  },

  async setStatus(id: number, status: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE users SET status = ? WHERE id = ?`, [status, id]);
  },

  async setRole(id: number, role: 'reader' | 'author'): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE users SET role = ? WHERE id = ?`, [role, id]);
  },

  async setPassword(id: number, hashed: string): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE users SET password = ? WHERE id = ?`, [hashed, id]);
  },

  async setVipExpire(id: number, expireAt: Date | null): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE users SET vip_expire_time = ? WHERE id = ?`,
      [expireAt, id]
    );
  },

  async addConsumption(id: number, amount: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE users SET total_consumption = total_consumption + ? WHERE id = ?`,
      [amount, id]
    );
  },

  async list(params: {
    keyword?: string;
    role?: 'reader' | 'author';
    status?: 0 | 1;
    startDate?: string;
    endDate?: string;
    offset: number;
    pageSize: number;
  }): Promise<{ list: UserRow[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.keyword) {
      where.push('(username LIKE ? OR nickname LIKE ? OR phone LIKE ?)');
      const k = `%${params.keyword}%`;
      args.push(k, k, k);
    }
    if (params.role) {
      where.push('role = ?');
      args.push(params.role);
    }
    if (params.status !== undefined) {
      where.push('status = ?');
      args.push(params.status);
    }
    if (params.startDate) {
      where.push('created_at >= ?');
      args.push(params.startDate);
    }
    if (params.endDate) {
      where.push('created_at <= ?');
      args.push(params.endDate);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<UserRow[]>(
      `SELECT ${USER_PUB_FIELDS} FROM users ${w} ORDER BY id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM users ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM users WHERE id = ?`, [id]);
  },

  async findIdsByTarget(target: 'all' | 'vip' | 'reader' | 'author'): Promise<number[]> {
    let sql = `SELECT id FROM users WHERE status = 1`;
    if (target === 'vip') sql += ` AND vip_expire_time IS NOT NULL AND vip_expire_time > NOW()`;
    else if (target === 'reader') sql += ` AND role = 'reader'`;
    else if (target === 'author') sql += ` AND role = 'author'`;
    const [rows] = await pool.query<RowDataPacket[]>(sql);
    return rows.map((r) => Number(r.id));
  },
};
