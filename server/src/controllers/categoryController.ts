import { Request, Response } from 'express';
import { CategoryModel } from '../models/category';
import { success } from '../utils/response';

export const categoryController = {
  async list(_req: Request, res: Response): Promise<void> {
    const list = await CategoryModel.listAll();
    success(res, list);
  },
};
