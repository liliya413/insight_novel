import { Request, Response } from 'express';
import { UserModel } from '../models/user';
import { BookModel } from '../models/book';
import { success, fail } from '../utils/response';

export const authorController = {
  async info(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const user = await UserModel.findById(id);
    if (!user || user.role !== 'author') {
      fail(res, 404, '作者不存在');
      return;
    }
    success(res, {
      id: user.id,
      nickname: user.nickname,
      avatar: user.avatar,
      signature: user.signature,
    });
  },

  async books(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const list = await BookModel.listByAuthor(id);
    success(res, list);
  },

  async stats(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    if (req.user.role !== 'author') {
      fail(res, 403, '仅作者可访问');
      return;
    }
    const books = await BookModel.listByAuthor(req.user.id);
    const totalWords = books.reduce((s, b) => s + Number(b.word_count || 0), 0);
    const totalView = books.reduce((s, b) => s + Number(b.view_count || 0), 0);
    success(res, { bookCount: books.length, totalWords, totalView, books });
  },
};
