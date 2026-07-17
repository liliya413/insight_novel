import { Response } from 'express';

export interface ApiResponse<T = unknown> {
  code: number;
  message: string;
  data: T | null;
}

export interface PaginationMeta {
  current: number;
  pageSize: number;
  total: number;
}

export function success<T>(res: Response, data: T, message = 'success'): Response {
  return res.json({ code: 200, message, data });
}

export function fail(res: Response, code: number, message: string): Response {
  return res.status(code >= 100 && code < 600 ? code : 500).json({
    code,
    message,
    data: null,
  });
}

export function paginate<T>(
  res: Response,
  list: T[],
  pagination: PaginationMeta,
  message = 'success'
): Response {
  return res.json({
    code: 200,
    message,
    data: { list, pagination },
  });
}

export function getPagination(query: Record<string, unknown>): { current: number; pageSize: number; offset: number } {
  let current = parseInt(String(query.current ?? query.page ?? 1), 10);
  let pageSize = parseInt(String(query.pageSize ?? query.size ?? 20), 10);
  if (!Number.isFinite(current) || current < 1) current = 1;
  if (!Number.isFinite(pageSize) || pageSize < 1) pageSize = 20;
  if (pageSize > 50) pageSize = 50;
  return { current, pageSize, offset: (current - 1) * pageSize };
}
