import { Request, Response } from 'express';
import { TagModel } from '../models/tag';
import { success, fail } from '../utils/response';

export const adminTagController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await TagModel.listAll();
    success(res, list);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { name, color, is_hot, sort_order } = req.body || {};
    if (!name) {
      fail(res, 400, '标签名必填');
      return;
    }
    const id = await TagModel.create({ name, color, is_hot, sort_order });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await TagModel.update(id, req.body || {});
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await TagModel.deleteById(id);
    success(res, null, '删除成功');
  },

  async setHot(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { is_hot } = req.body || {};
    await TagModel.setHot(id, is_hot ? 1 : 0);
    success(res, null, '更新成功');
  },
};
