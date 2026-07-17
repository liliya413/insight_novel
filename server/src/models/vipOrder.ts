import { RowDataPacket, ResultSetHeader } from 'mysql2';
import { pool } from '../config/database';

export interface VipOrderRow extends RowDataPacket {
  id: number;
  order_no: string;
  user_id: number;
  plan_id: number;
  plan_type: 'monthly' | 'quarterly' | 'yearly' | 'permanent';
  amount: string;
  pay_method: string;
  transaction_no: string | null;
  status: number;
  paid_at: string | null;
  expire_at: string | null;
  refund_at: string | null;
  refund_admin_id: number | null;
  created_at: string;
}

const ORDER_FIELDS = `id, order_no, user_id, plan_id, plan_type, amount, pay_method,
  transaction_no, status, paid_at, expire_at, refund_at, refund_admin_id, created_at`;

export const VipOrderModel = {
  async findById(id: number): Promise<VipOrderRow | null> {
    const [rows] = await pool.query<VipOrderRow[]>(
      `SELECT ${ORDER_FIELDS} FROM vip_orders WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  },

  async findByOrderNo(orderNo: string): Promise<VipOrderRow | null> {
    const [rows] = await pool.query<VipOrderRow[]>(
      `SELECT ${ORDER_FIELDS} FROM vip_orders WHERE order_no = ? LIMIT 1`,
      [orderNo]
    );
    return rows[0] || null;
  },

  async create(data: {
    order_no: string;
    user_id: number;
    plan_id: number;
    plan_type: VipOrderRow['plan_type'];
    amount: number | string;
    pay_method?: string;
  }): Promise<number> {
    const [r] = await pool.query<ResultSetHeader>(
      `INSERT INTO vip_orders(order_no, user_id, plan_id, plan_type, amount, pay_method, status)
       VALUES (?,?,?,?,?,?,0)`,
      [
        data.order_no,
        data.user_id,
        data.plan_id,
        data.plan_type,
        data.amount,
        data.pay_method || 'mock',
      ]
    );
    return r.insertId;
  },

  async markPaid(id: number, expireAt: Date | null, transactionNo?: string): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE vip_orders
          SET status = 1, paid_at = NOW(), expire_at = ?, transaction_no = COALESCE(?, transaction_no)
        WHERE id = ?`,
      [expireAt, transactionNo || null, id]
    );
  },

  // markPaidByOrderNo：微信支付回调按商户订单号确认支付成功。
  async markPaidByOrderNo(orderNo: string, expireAt: Date | null, transactionNo?: string): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE vip_orders
          SET status = 1, paid_at = NOW(), expire_at = ?, transaction_no = COALESCE(?, transaction_no)
        WHERE order_no = ? AND status = 0`,
      [expireAt, transactionNo || null, orderNo]
    );
  },

  // updatePayMethod：记录用户选择的支付方式。
  async updatePayMethod(id: number, payMethod: string): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE vip_orders SET pay_method = ? WHERE id = ?`,
      [payMethod, id]
    );
  },

  async refund(id: number, adminId: number): Promise<void> {
    await pool.query<ResultSetHeader>(
      `UPDATE vip_orders SET status = 2, refund_at = NOW(), refund_admin_id = ? WHERE id = ? AND status = 1`,
      [adminId, id]
    );
  },

  async listByUser(userId: number): Promise<VipOrderRow[]> {
    const [rows] = await pool.query<VipOrderRow[]>(
      `SELECT ${ORDER_FIELDS} FROM vip_orders WHERE user_id = ? ORDER BY id DESC`,
      [userId]
    );
    return rows;
  },

  async listForAdmin(params: {
    orderNo?: string;
    userKeyword?: string;
    planType?: VipOrderRow['plan_type'];
    status?: number;
    startDate?: string;
    endDate?: string;
    offset: number;
    pageSize: number;
  }): Promise<{ list: RowDataPacket[]; total: number }> {
    const where: string[] = [];
    const args: unknown[] = [];
    if (params.orderNo) {
      where.push('o.order_no LIKE ?');
      args.push(`%${params.orderNo}%`);
    }
    if (params.userKeyword) {
      where.push('(u.nickname LIKE ? OR u.phone LIKE ?)');
      args.push(`%${params.userKeyword}%`, `%${params.userKeyword}%`);
    }
    if (params.planType) {
      where.push('o.plan_type = ?');
      args.push(params.planType);
    }
    if (params.status !== undefined) {
      where.push('o.status = ?');
      args.push(params.status);
    }
    if (params.startDate) {
      where.push('o.created_at >= ?');
      args.push(params.startDate);
    }
    if (params.endDate) {
      where.push('o.created_at <= ?');
      args.push(params.endDate);
    }
    const w = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT o.id, o.order_no, o.user_id, o.plan_id, o.plan_type, o.amount, o.pay_method,
              o.status, o.paid_at, o.expire_at, o.refund_at, o.created_at,
              u.nickname AS user_nickname, u.phone AS user_phone, u.avatar AS user_avatar
         FROM vip_orders o LEFT JOIN users u ON u.id = o.user_id
         ${w}
         ORDER BY o.id DESC LIMIT ? OFFSET ?`,
      [...args, params.pageSize, params.offset]
    );
    const [cnt] = await pool.query<RowDataPacket[]>(
      `SELECT COUNT(*) AS total FROM vip_orders o LEFT JOIN users u ON u.id = o.user_id ${w}`,
      args
    );
    return { list: rows, total: Number(cnt[0]?.total ?? 0) };
  },

  async statsToday(): Promise<{ orderCount: number; amount: number; refundCount: number }> {
    const [rows] = await pool.query<RowDataPacket[]>(
      `SELECT
         SUM(CASE WHEN DATE(created_at) = CURDATE() THEN 1 ELSE 0 END) AS oc,
         SUM(CASE WHEN status = 1 AND DATE(paid_at) = CURDATE() THEN amount ELSE 0 END) AS am,
         SUM(CASE WHEN status = 2 AND DATE(refund_at) = CURDATE() THEN 1 ELSE 0 END) AS rc
       FROM vip_orders`
    );
    return {
      orderCount: Number(rows[0]?.oc ?? 0),
      amount: Number(rows[0]?.am ?? 0),
      refundCount: Number(rows[0]?.rc ?? 0),
    };
  },
};
