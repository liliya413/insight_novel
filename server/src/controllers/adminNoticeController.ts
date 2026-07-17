import { Request, Response } from 'express';
import { NoticeModel } from '../models/notice';
import { MessageModel } from '../models/message';
import { UserModel } from '../models/user';
import { success, fail, paginate, getPagination } from '../utils/response';

export const adminNoticeController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const status = req.query.status as 'draft' | 'published' | 'recalled' | undefined;
    const { list, total } = await NoticeModel.list({ status, offset, pageSize });
    paginate(res, list, { current, pageSize, total });
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const notice = await NoticeModel.findById(id);
    if (!notice) {
      fail(res, 404, '公告不存在');
      return;
    }
    success(res, notice);
  },

  async create(req: Request, res: Response): Promise<void> {
    const { title, content, type, target } = req.body || {};
    if (!title) {
      fail(res, 400, '标题必填');
      return;
    }
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const id = await NoticeModel.create({
      title,
      content,
      type,
      target,
      publisher_admin_id: req.admin.id,
    });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await NoticeModel.update(id, req.body || {});
    success(res, null, '更新成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await NoticeModel.deleteById(id);
    await MessageModel.deleteByNoticeId(id);
    success(res, null, '删除成功');
  },

  async publish(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const notice = await NoticeModel.findById(id);
    if (!notice) {
      fail(res, 404, '公告不存在');
      return;
    }
    await NoticeModel.publish(id);
    const userIds = await UserModel.findIdsByTarget(notice.target);
    await MessageModel.batchInsertByNotice(notice.id, userIds, {
      title: notice.title,
      content: notice.content,
      type: 'system',
    });
    success(res, { pushedCount: userIds.length }, '发布成功');
  },

  async recall(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await NoticeModel.recall(id);
    await MessageModel.deleteByNoticeId(id);
    success(res, null, '已撤回');
  },
};
