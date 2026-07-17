import { Request, Response } from 'express';
import { TagModel } from '../models/tag';
import { success } from '../utils/response';

export const tagController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await TagModel.listAll();
    success(res, list);
  },

  async hot(_req: Request, res: Response): Promise<void> {
    const list = await TagModel.listHot();
    success(res, list);
  },
};
