import { Request, Response } from 'express';
import { NoticeModel } from '../models/notice';
import { success, fail, getPagination } from '../utils/response';

export const noticeController = {
  async list(req: Request, res: Response): Promise<void> {
    const { offset, pageSize } = getPagination(req.query);
    const list = await NoticeModel.listPublic({ offset, pageSize });
    success(res, list);
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const notice = await NoticeModel.findById(id);
    if (!notice || notice.status !== 'published') {
      fail(res, 404, '公告不存在');
      return;
    }
    success(res, notice);
  },
};
