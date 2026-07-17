import { Request, Response, NextFunction } from 'express';
import { pool } from '../config/database';

interface LogMeta {
  module: string;
  action: string;
  description?: (req: Request) => string;
  targetType?: string;
  targetIdFrom?: 'params' | 'body';
  targetIdKey?: string;
}

export function adminLog(meta: LogMeta) {
  return (req: Request, res: Response, next: NextFunction): void => {
    res.on('finish', () => {
      if (!req.admin) return;
      if (res.statusCode >= 400) return;

      const adminId = req.admin.id;
      const ip = (req.headers['x-forwarded-for'] as string) || req.socket.remoteAddress || '';
      const ua = (req.headers['user-agent'] as string) || '';
      const description = meta.description ? meta.description(req) : '';
      let targetId: number | null = null;
      if (meta.targetIdFrom && meta.targetIdKey) {
        const src = meta.targetIdFrom === 'params' ? req.params : req.body;
        const v = Number((src as Record<string, unknown>)[meta.targetIdKey]);
        if (Number.isFinite(v)) targetId = v;
      }

      pool
        .query(
          `INSERT INTO admin_logs(admin_id, action, module, description, target_type, target_id, ip, user_agent)
           VALUES (?,?,?,?,?,?,?,?)`,
          [adminId, meta.action, meta.module, description, meta.targetType || null, targetId, ip, ua]
        )
        .catch((err) => {
          // eslint-disable-next-line no-console
          console.error('[adminLog] 写入失败:', err);
        });
    });
    next();
  };
}
