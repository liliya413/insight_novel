import { Request, Response } from 'express';
import { BooklistModel } from '../models/booklist';
import { success, fail } from '../utils/response';

// normalizeBookIds：把后台传入的书籍 ID 列表转换为去重后的数字数组。
function normalizeBookIds(value: unknown): number[] {
  if (!Array.isArray(value)) return [];
  return Array.from(new Set(value.map((item) => Number(item)).filter(Boolean)));
}

export const adminBooklistController = {
  async list(req: Request, res: Response): Promise<void> {
    const type = req.query.type ? String(req.query.type) : undefined;
    const list = await BooklistModel.list({ type });
    success(res, list);
  },

  async detail(req: Request, res: Response): Promise<void> {
    const detail = await BooklistModel.findById(Number(req.params.id));
    if (!detail) {
      fail(res, 404, '书单不存在');
      return;
    }
    success(res, detail);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { title } = req.body || {};
    if (!title) {
      fail(res, 400, '书单标题必填');
      return;
    }
    const id = await BooklistModel.create({
      ...req.body,
      book_ids: normalizeBookIds(req.body?.book_ids),
    });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    await BooklistModel.update(Number(req.params.id), {
      ...req.body,
      book_ids: normalizeBookIds(req.body?.book_ids),
    });
    success(res, null, '更新成功');
  },

  async setActive(req: Request, res: Response): Promise<void> {
    await BooklistModel.setActive(Number(req.params.id), req.body?.is_active ? 1 : 0);
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    await BooklistModel.deleteById(Number(req.params.id));
    success(res, null, '删除成功');
  },
};
