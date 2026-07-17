import { Request, Response } from 'express';
import { CommentModel } from '../models/comment';
import { MessageModel } from '../models/message';
import { success, fail, paginate, getPagination } from '../utils/response';

// sendCommentAuditMessage：向评论作者发送审核结果站内消息。
async function sendCommentAuditMessage(commentId: number, status: 1 | 2): Promise<void> {
  const comment = await CommentModel.findForMessage(commentId);
  if (!comment) return;
  const approved = status === 1;
  const bookTitle = comment.book_title || '该书';
  await MessageModel.createForUser({
    userId: comment.user_id,
    type: 'interaction',
    title: approved ? '评论审核通过' : '评论审核未通过',
    content: approved
      ? `你在《${bookTitle}》发表的评论已通过审核并公开展示。`
      : `你在《${bookTitle}》发表的评论未通过审核，可修改后重新提交。`,
  });
}

export const adminCommentController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { bookKeyword, status } = req.query as Record<string, string>;
    const { list, total } = await CommentModel.listForAdmin({
      bookKeyword,
      status: status !== undefined ? (Number(status) as 0 | 1 | 2) : undefined,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async stats(_req: Request, res: Response): Promise<void> {
    const stats = await CommentModel.stats();
    success(res, stats);
  },

  async audit(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { status } = req.body || {};
    if (![1, 2].includes(Number(status))) {
      fail(res, 400, 'status 必须为 1 或 2');
      return;
    }
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    await CommentModel.audit(id, status, req.admin.id);
    await sendCommentAuditMessage(id, Number(status) as 1 | 2);
    success(res, null, '审核成功');
  },

  async batchAudit(req: Request, res: Response): Promise<void> {
    const { ids, status } = req.body || {};
    if (!Array.isArray(ids) || !ids.length) {
      fail(res, 400, '请选择评论');
      return;
    }
    if (![1, 2].includes(Number(status))) {
      fail(res, 400, 'status 必须为 1 或 2');
      return;
    }
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const commentIds = ids.map(Number);
    await CommentModel.batchAudit(commentIds, status, req.admin.id);
    for (const commentId of commentIds) {
      await sendCommentAuditMessage(commentId, Number(status) as 1 | 2);
    }
    success(res, null, '批量审核成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await CommentModel.deleteById(id);
    success(res, null, '删除成功');
  },
};
