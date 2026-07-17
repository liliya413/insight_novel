import { Request, Response } from 'express';
import { ReadHistoryModel } from '../models/readHistory';
import { success, fail } from '../utils/response';

export const readHistoryController = {
  // list：获取当前用户阅读历史。
  async list(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await ReadHistoryModel.listLatestByUser(req.user.id);
    success(res, list);
  },

  // clear：清空当前用户阅读历史。
  async clear(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    await ReadHistoryModel.clearByUser(req.user.id);
    success(res, null, '阅读历史已清空');
  },
};
