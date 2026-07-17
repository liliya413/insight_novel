import { Request, Response, NextFunction } from 'express';
import { verifyAdminToken } from '../utils/jwt';
import { fail } from '../utils/response';

export function adminAuth(req: Request, res: Response, next: NextFunction): void {
  const header = req.headers.authorization || '';
  const [, token] = header.split(' ');
  if (!token) {
    fail(res, 401, '未登录');
    return;
  }
  try {
    const payload = verifyAdminToken(token);
    if (payload.subjectType !== 'admin') {
      fail(res, 401, 'Token 类型错误');
      return;
    }
    req.admin = payload;
    next();
  } catch {
    fail(res, 401, '管理员 Token 无效或已过期');
  }
}
