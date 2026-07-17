import { Request, Response } from 'express';
import { FavoriteModel } from '../models/favorite';
import { success, fail } from '../utils/response';

export const favoriteController = {
  // list：获取当前用户收藏列表。
  async list(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await FavoriteModel.list(req.user.id);
    success(res, list);
  },

  // add：收藏指定小说。
  async add(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { bookId } = req.body || {};
    if (!bookId) {
      fail(res, 400, 'bookId 必填');
      return;
    }
    await FavoriteModel.add(req.user.id, Number(bookId));
    success(res, null, '已收藏');
  },

  // remove：取消收藏指定小说。
  async remove(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    await FavoriteModel.remove(req.user.id, Number(req.params.bookId));
    success(res, null, '已取消收藏');
  },
};
