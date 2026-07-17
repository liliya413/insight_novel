import { Request, Response } from 'express';
import { BookshelfModel } from '../models/bookshelf';
import { success, fail } from '../utils/response';

export const bookshelfController = {
  async list(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await BookshelfModel.list(req.user.id);
    success(res, list);
  },

  async add(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { bookId, chapterId, progress } = req.body || {};
    if (!bookId) {
      fail(res, 400, 'bookId 必填');
      return;
    }
    await BookshelfModel.add(req.user.id, Number(bookId), chapterId ? Number(chapterId) : undefined, progress);
    success(res, null, '已加入书架');
  },

  async remove(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const bookId = Number(req.params.bookId);
    await BookshelfModel.remove(req.user.id, bookId);
    success(res, null, '已移出书架');
  },

  async progress(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const bookId = Number(req.params.bookId);
    const { chapterId, progress } = req.body || {};
    await BookshelfModel.updateProgress(req.user.id, bookId, Number(chapterId), Number(progress || 0));
    success(res, null, '已更新');
  },
};
