import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface VipPlanRow extends RowDataPacket {
  id: number;
  name: string;
  code: 'monthly' | 'quarterly' | 'yearly' | 'permanent';
  duration_days: number;
  price: string;
  original_price: string;
  benefits: string | null;
  is_active: number;
  sort_order: number;
  created_at: string;
  updated_at: string;
}

export const VipPlanModel = {
  async listActive(): Promise<VipPlanRow[]> {
    const [rows] = await pool.query<VipPlanRow[]>(
      `SELECT id, name, code, duration_days, price, original_price, benefits,
              is_active, sort_order, created_at, updated_at
         FROM vip_plans WHERE is_active = 1 ORDER BY sort_order ASC, id ASC`
    );
    return rows;
  },

  async listAll(): Promise<VipPlanRow[]> {
    const [rows] = await pool.query<VipPlanRow[]>(
      `SELECT id, name, code, duration_days, price, original_price, benefits,
              is_active, sort_order, created_at, updated_at
         FROM vip_plans ORDER BY sort_order ASC, id ASC`
    );
    return rows;
  },

  async findById(id: number): Promise<VipPlanRow | null> {
    const [rows] = await pool.query<VipPlanRow[]>(
      `SELECT id, name, code, duration_days, price, original_price, benefits,
              is_active, sort_order, created_at, updated_at
         FROM vip_plans WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async create(data: Omit<VipPlanRow, 'id' | 'created_at' | 'updated_at'> & { is_active?: number; sort_order?: number }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO vip_plans(name, code, duration_days, price, original_price, benefits, is_active, sort_order)
       VALUES (?,?,?,?,?,?,?,?)`,
      [
        data.name,
        data.code,
        data.duration_days,
        data.price,
        data.original_price,
        data.benefits || null,
        data.is_active ?? 1,
        data.sort_order ?? 0,
      ]
    );
    return r.insertId;
  },

  async update(id: number, data: Partial<Omit<VipPlanRow, 'id' | 'created_at' | 'updated_at'>>): Promise<void> {
    const fields: string[] = [];
    const params: unknown[] = [];
    for (const [k, v] of Object.entries(data)) {
      if (v === undefined) continue;
      fields.push(`${k} = ?`);
      params.push(v);
    }
    if (!fields.length) return;
    params.push(id);
    await pool.query<ResultSetHeader>(
      `UPDATE vip_plans SET ${fields.join(', ')} WHERE id = ?`,
      params
    );
  },

  async setActive(id: number, isActive: 0 | 1): Promise<void> {
    await pool.query<ResultSetHeader>(`UPDATE vip_plans SET is_active = ? WHERE id = ?`, [isActive, id]);
  },

  async deleteById(id: number): Promise<void> {
    await pool.query<ResultSetHeader>(`DELETE FROM vip_plans WHERE id = ?`, [id]);
  },
};
