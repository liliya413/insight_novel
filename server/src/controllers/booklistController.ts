import { Request, Response } from 'express';
import { BooklistModel } from '../models/booklist';
import { success, fail } from '../utils/response';

export const booklistController = {
  async list(req: Request, res: Response): Promise<void> {
    const type = req.query.type ? String(req.query.type) : undefined;
    const list = await BooklistModel.list({ type, onlyActive: true });
    success(res, list);
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const detail = await BooklistModel.findById(id);
    if (!detail || !detail.is_active) {
      fail(res, 404, '书单不存在');
      return;
    }
    success(res, detail);
  },
};
