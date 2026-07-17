import { Request, Response, NextFunction } from 'express';
import { fail } from '../utils/response';

export function roleGuard(...roles: Array<'reader' | 'author'>) {
  return (req: Request, res: Response, next: NextFunction): void => {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    if (roles.length && !roles.includes(req.user.role as 'reader' | 'author')) {
      fail(res, 403, '权限不足');
      return;
    }
    next();
  };
}
