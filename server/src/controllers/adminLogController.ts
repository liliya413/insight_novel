import { Request, Response } from 'express';
import { AdminLogModel } from '../models/adminLog';
import { paginate, getPagination } from '../utils/response';

export const adminLogController = {
  async listOperation(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { adminId, action, module: mod, startDate, endDate } = req.query as Record<string, string>;
    const { list, total } = await AdminLogModel.list({
      adminId: adminId ? Number(adminId) : undefined,
      action,
      module: mod,
      startDate,
      endDate,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async listLogin(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { adminId } = req.query as Record<string, string>;
    const { list, total } = await AdminLogModel.listLogin({
      adminId: adminId ? Number(adminId) : undefined,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },
};
