import { Request, Response } from 'express';
import { VipOrderModel } from '../models/vipOrder';
import { UserModel } from '../models/user';
import { success, fail, paginate, getPagination } from '../utils/response';

export const adminOrderController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { orderNo, userKeyword, planType, status, startDate, endDate } = req.query as Record<string, string>;
    const { list, total } = await VipOrderModel.listForAdmin({
      orderNo,
      userKeyword,
      planType: planType as 'monthly' | 'quarterly' | 'yearly' | 'permanent' | undefined,
      status: status !== undefined ? Number(status) : undefined,
      startDate,
      endDate,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const order = await VipOrderModel.findById(id);
    if (!order) {
      fail(res, 404, '订单不存在');
      return;
    }
    const user = await UserModel.findById(order.user_id);
    success(res, {
      ...order,
      user: user
        ? {
            id: user.id,
            nickname: user.nickname,
            phone: user.phone,
            avatar: user.avatar,
          }
        : null,
    });
  },

  async refund(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const order = await VipOrderModel.findById(id);
    if (!order) {
      fail(res, 404, '订单不存在');
      return;
    }
    if (order.status !== 1) {
      fail(res, 400, '当前订单不可退款');
      return;
    }
    await VipOrderModel.refund(id, req.admin.id);
    success(res, null, '退款成功');
  },
};
