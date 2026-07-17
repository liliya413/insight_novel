import { Request, Response } from 'express';
import { ChapterModel } from '../models/chapter';
import { DownloadModel } from '../models/download';
import { success, fail } from '../utils/response';

export const downloadController = {
  // list：获取当前用户离线下载任务。
  async list(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await DownloadModel.list(req.user.id);
    success(res, list);
  },

  // add：把一本书的指定章节加入下载任务。
  async add(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { bookId, chapterIds } = req.body || {};
    const id = Number(bookId);
    if (!id) {
      fail(res, 400, 'bookId 必填');
      return;
    }
    let ids = Array.isArray(chapterIds) ? chapterIds.map(Number).filter(Boolean) : [];
    if (!ids.length) {
      const { list } = await ChapterModel.listByBook(id, { pageSize: 1000, offset: 0 });
      ids = list.map((chapter) => Number(chapter.id)).filter(Boolean);
    }
    if (!ids.length) {
      fail(res, 400, '暂无可下载章节');
      return;
    }
    const count = await DownloadModel.addMany(req.user.id, id, ids.slice(0, 1000));
    success(res, { count }, `已加入 ${count} 个下载任务`);
  },

  // remove：删除单条离线下载任务。
  async remove(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    await DownloadModel.remove(req.user.id, Number(req.params.id));
    success(res, null, '已删除');
  },

  // clear：清空当前用户下载任务。
  async clear(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    await DownloadModel.clear(req.user.id);
    success(res, null, '下载任务已清空');
  },
};
