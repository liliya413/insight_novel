import { Request, Response } from 'express';
import { MessageModel } from '../models/message';
import { success, fail, paginate, getPagination } from '../utils/response';

export const messageController = {
  async list(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { current, pageSize, offset } = getPagination(req.query);
    const { list, total } = await MessageModel.listByUser(req.user.id, { offset, pageSize });
    paginate(res, list, { current, pageSize, total });
  },

  async unread(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      success(res, { count: 0 });
      return;
    }
    const count = await MessageModel.unreadCount(req.user.id);
    success(res, { count });
  },

  async markRead(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const id = Number(req.params.id);
    await MessageModel.markRead(id, req.user.id);
    success(res, null, '已标记为已读');
  },

  async markAllRead(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    await MessageModel.markAllRead(req.user.id);
    success(res, null, '全部已读');
  },
};
