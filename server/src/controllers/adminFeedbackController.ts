import { Request, Response } from 'express';
import { FeedbackModel, FeedbackStatus } from '../models/feedback';
import { success, paginate, getPagination } from '../utils/response';

export const adminFeedbackController = {
  // list：后台分页查询用户反馈。
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { status, type, keyword } = req.query as Record<string, string>;
    const result = await FeedbackModel.listForAdmin({
      status: status as FeedbackStatus | undefined,
      type,
      keyword,
      offset,
      pageSize,
    });
    paginate(res, result.list, { current, pageSize, total: result.total });
  },

  // updateStatus：后台处理反馈状态和回复内容。
  async updateStatus(req: Request, res: Response): Promise<void> {
    await FeedbackModel.updateStatus(Number(req.params.id), {
      status: req.body?.status as FeedbackStatus,
      reply: req.body?.reply,
      adminId: req.admin?.id,
    });
    success(res, null, '处理成功');
  },

  // remove：后台删除指定反馈。
  async remove(req: Request, res: Response): Promise<void> {
    await FeedbackModel.deleteById(Number(req.params.id));
    success(res, null, '删除成功');
  },
};
