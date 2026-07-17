import { Request, Response } from 'express';
import { VipPlanModel } from '../models/vipPlan';
import { success, fail } from '../utils/response';

export const adminVipPlanController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await VipPlanModel.listAll();
    success(res, list);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { name, code, duration_days, price, original_price, benefits, is_active, sort_order } = req.body || {};
    if (!name || !code || duration_days === undefined || price === undefined) {
      fail(res, 400, '套餐名/编码/时长/价格必填');
      return;
    }
    const id = await VipPlanModel.create({
      name,
      code,
      duration_days: Number(duration_days),
      price,
      original_price: original_price ?? price,
      benefits: benefits ?? null,
      is_active: is_active ?? 1,
      sort_order: sort_order ?? 0,
    } as never);
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await VipPlanModel.update(id, req.body || {});
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await VipPlanModel.deleteById(id);
    success(res, null, '删除成功');
  },

  async setActive(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { is_active } = req.body || {};
    await VipPlanModel.setActive(id, is_active ? 1 : 0);
    success(res, null, '更新成功');
  },
};
