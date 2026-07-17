import { Request, Response } from 'express';
import { BannerModel } from '../models/banner';
import { success, fail } from '../utils/response';

export const adminBannerController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await BannerModel.listAll();
    success(res, list);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { title, image_url, link_type, link_target, book_id, sort_order, start_time, end_time, is_active } = req.body || {};
    if (!image_url) {
      fail(res, 400, '图片必填');
      return;
    }
    const id = await BannerModel.create({
      title,
      image_url,
      link_type,
      link_target,
      book_id,
      sort_order,
      start_time,
      end_time,
      is_active,
    });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await BannerModel.update(id, req.body || {});
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await BannerModel.deleteById(id);
    success(res, null, '删除成功');
  },

  async setStatus(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { is_active } = req.body || {};
    await BannerModel.setActive(id, is_active ? 1 : 0);
    success(res, null, '更新成功');
  },

  async batchSort(req: Request, res: Response): Promise<void> {
    const { items } = req.body || {};
    if (!Array.isArray(items)) {
      fail(res, 400, 'items 必填');
      return;
    }
    await BannerModel.batchSort(items);
    success(res, null, '排序更新成功');
  },
};
