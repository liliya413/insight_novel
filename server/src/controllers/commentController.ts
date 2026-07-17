import { Request, Response } from 'express';
import { CommentModel } from '../models/comment';
import { MessageModel } from '../models/message';
import { SystemSettingsModel } from '../models/systemSettings';
import { success, fail, paginate, getPagination } from '../utils/response';

export const commentController = {
  async listByBook(req: Request, res: Response): Promise<void> {
    const bookId = Number(req.params.bookId);
    const { current, pageSize, offset } = getPagination(req.query);
    const { list, total } = await CommentModel.listByBook(bookId, { offset, pageSize, viewerUserId: req.user?.id });
    paginate(res, list, { current, pageSize, total });
  },

  async create(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { book_id, content, rating } = req.body || {};
    if (!book_id || !content) {
      fail(res, 400, '书籍和内容必填');
      return;
    }
    const auditFlag = (await SystemSettingsModel.getValue('comment_audit')) || '1';
    const status: 0 | 1 = auditFlag === '0' ? 1 : 0;
    const id = await CommentModel.create({
      user_id: req.user.id,
      book_id: Number(book_id),
      content,
      rating,
      status,
    });
    const comment = await CommentModel.findForMessage(id);
    const bookTitle = comment?.book_title || '该书';
    await MessageModel.createForUser({
      userId: req.user.id,
      type: 'interaction',
      title: status === 1 ? '评论发布成功' : '评论已提交审核',
      content: status === 1
        ? `你在《${bookTitle}》发表的评论已公开展示。`
        : `你在《${bookTitle}》发表的评论已进入审核，审核通过后会公开展示。`,
    });
    success(res, { id, status }, status === 1 ? '评论成功' : '评论已提交，等待审核');
  },

  async myList(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    // list：当前用户发表过的评论列表，用于个人中心“我的评论”页面。
    const list = await CommentModel.listByUser(req.user.id);
    success(res, list);
  },

  async remove(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const id = Number(req.params.id);
    await CommentModel.deleteById(id, req.user.id);
    success(res, null, '删除成功');
  },

  async like(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await CommentModel.incrementLike(id);
    success(res, null, '已点赞');
  },
};
