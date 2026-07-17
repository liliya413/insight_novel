import { Request, Response } from 'express';
import { CategoryModel } from '../models/category';
import { success, fail } from '../utils/response';

export const adminCategoryController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await CategoryModel.listAll();
    success(res, list);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { name, icon, sort_order } = req.body || {};
    if (!name) {
      fail(res, 400, '分类名必填');
      return;
    }
    const id = await CategoryModel.create({ name, icon, sort_order });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await CategoryModel.update(id, req.body || {});
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await CategoryModel.deleteById(id);
    success(res, null, '删除成功');
  },

  async batchSort(req: Request, res: Response): Promise<void> {
    const { items } = req.body || {};
    if (!Array.isArray(items)) {
      fail(res, 400, 'items 必填');
      return;
    }
    await CategoryModel.batchSort(items);
    success(res, null, '排序更新成功');
  },
};
