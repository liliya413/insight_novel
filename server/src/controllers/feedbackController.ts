import { Request, Response } from 'express';
import { FeedbackModel } from '../models/feedback';
import { success, fail } from '../utils/response';

export const feedbackController = {
  // create：提交帮助与反馈。
  async create(req: Request, res: Response): Promise<void> {
    const { type, title, content, contact } = req.body || {};
    if (!title || !content) {
      fail(res, 400, '标题和内容必填');
      return;
    }
    const id = await FeedbackModel.create({
      userId: req.user?.id,
      type,
      title: String(title).trim(),
      content: String(content).trim(),
      contact: contact ? String(contact).trim() : undefined,
    });
    success(res, { id }, '反馈已提交');
  },

  // myList：获取当前用户提交过的反馈。
  async myList(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await FeedbackModel.listByUser(req.user.id);
    success(res, list);
  },
};
