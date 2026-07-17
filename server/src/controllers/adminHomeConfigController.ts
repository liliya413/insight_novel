import { Request, Response } from 'express';
import { HomeConfigModel } from '../models/homeConfig';
import { success, fail } from '../utils/response';

// normalizeSlots：把前端提交的频道配置转成可写入数据库的安全结构。
function normalizeSlots(value: unknown): Array<{ slot_index: number; channel_key: string; book_id?: number | null; sort_order?: number; is_active?: 0 | 1 }> {
  if (!Array.isArray(value)) return [];
  return value
    .map((item) => ({
      slot_index: Number((item as Record<string, unknown>).slot_index),
      channel_key: String((item as Record<string, unknown>).channel_key || ''),
      book_id:
        (item as Record<string, unknown>).book_id === '' || (item as Record<string, unknown>).book_id === null
          ? null
          : Number((item as Record<string, unknown>).book_id),
      sort_order: Number((item as Record<string, unknown>).sort_order ?? 0),
      is_active: Number((item as Record<string, unknown>).is_active ?? 1) ? 1 : 0 as 0 | 1,
    }))
    .filter((item) => Number.isFinite(item.slot_index) && item.channel_key);
}

export const adminHomeConfigController = {
  // list：获取后台频道配置列表。
  async list(_req: Request, res: Response): Promise<void> {
    const list = await HomeConfigModel.listAll();
    success(res, list);
  },

  // update：批量更新后台频道配置。
  async update(req: Request, res: Response): Promise<void> {
    const items = normalizeSlots(req.body?.items);
    if (!items.length) {
      fail(res, 400, 'items 必填');
      return;
    }
    await HomeConfigModel.upsertMany(items);
    success(res, null, '更新成功');
  },
};
