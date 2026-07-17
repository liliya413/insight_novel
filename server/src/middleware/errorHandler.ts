import { Request, Response, NextFunction } from 'express';
import { fail } from '../utils/response';

export function notFoundHandler(req: Request, res: Response): void {
  fail(res, 404, `路由不存在: ${req.method} ${req.originalUrl}`);
}

// eslint-disable-next-line @typescript-eslint/no-unused-vars
export function errorHandler(err: Error, _req: Request, res: Response, _next: NextFunction): void {
  // eslint-disable-next-line no-console
  console.error('[errorHandler]', err);
  if (res.headersSent) return;
  fail(res, 500, err.message || '服务器内部错误');
}
