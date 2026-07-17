import { Request, Response, NextFunction } from 'express';
import { fail } from '../utils/response';

export function superAdminGuard(req: Request, res: Response, next: NextFunction): void {
  if (!req.admin) {
    fail(res, 401, '未登录');
    return;
  }
  if (req.admin.role !== 'super') {
    fail(res, 403, '需要超级管理员权限');
    return;
  }
  next();
}
