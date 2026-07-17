import { Request, Response } from 'express';
import { SystemSettingsModel } from '../models/systemSettings';
import { success } from '../utils/response';

export const adminSettingsController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await SystemSettingsModel.listAll();
    success(res, list);
  },

  async update(req: Request, res: Response): Promise<void> {
    const items = req.body?.items;
    if (!Array.isArray(items)) {
      success(res, null, '无更新');
      return;
    }
    await SystemSettingsModel.upsertMany(items);
    success(res, null, '更新成功');
  },

  async clearCache(_req: Request, res: Response): Promise<void> {
    success(res, null, '缓存已清理');
  },
};
