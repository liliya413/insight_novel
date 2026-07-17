import { Request, Response, NextFunction } from 'express';

export function requestLogger(req: Request, _res: Response, next: NextFunction): void {
  const start = Date.now();
  const { method, originalUrl } = req;
  // eslint-disable-next-line no-console
  console.log(`[${new Date().toISOString()}] -> ${method} ${originalUrl}`);
  _res.on('finish', () => {
    const ms = Date.now() - start;
    // eslint-disable-next-line no-console
    console.log(
      `[${new Date().toISOString()}] <- ${method} ${originalUrl} ${_res.statusCode} ${ms}ms`
    );
  });
  next();
}
