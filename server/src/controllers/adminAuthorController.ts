import { Request, Response } from 'express';
import { UserModel } from '../models/user';
import { BookModel } from '../models/book';
import { success, fail, paginate, getPagination } from '../utils/response';

export const adminAuthorController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { keyword, status } = req.query as Record<string, string>;
    const { list, total } = await UserModel.list({
      keyword,
      role: 'author',
      status: status !== undefined ? (Number(status) as 0 | 1) : undefined,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const user = await UserModel.findById(id);
    if (!user || user.role !== 'author') {
      fail(res, 404, '作者不存在');
      return;
    }
    const books = await BookModel.listByAuthor(id);
    const totalWords = books.reduce((sum, b) => sum + Number(b.word_count || 0), 0);
    const { password: _password, ...rest } = user;
    void _password;
    success(res, { ...rest, books, total_words: totalWords });
  },

  async demote(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await UserModel.setRole(id, 'reader');
    success(res, null, '已降级为读者');
  },
};
