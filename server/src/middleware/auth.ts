import { Request, Response, NextFunction } from 'express';
import { verifyUserToken, JwtPayload } from '../utils/jwt';
import { fail } from '../utils/response';

declare global {
  // eslint-disable-next-line @typescript-eslint/no-namespace
  namespace Express {
    interface Request {
      user?: JwtPayload;
      admin?: JwtPayload;
    }
  }
}

export function authRequired(req: Request, res: Response, next: NextFunction): void {
  const header = req.headers.authorization || '';
  const [, token] = header.split(' ');
  if (!token) {
    fail(res, 401, '未登录');
    return;
  }
  try {
    const payload = verifyUserToken(token);
    if (payload.subjectType !== 'user') {
      fail(res, 401, 'Token 类型错误');
      return;
    }
    req.user = payload;
    next();
  } catch {
    fail(res, 401, 'Token 无效或已过期');
  }
}

export function authOptional(req: Request, _res: Response, next: NextFunction): void {
  const header = req.headers.authorization || '';
  const [, token] = header.split(' ');
  if (!token) return next();
  try {
    const payload = verifyUserToken(token);
    if (payload.subjectType === 'user') req.user = payload;
  } catch {
    // 忽略，按未登录处理
  }
  next();
}
