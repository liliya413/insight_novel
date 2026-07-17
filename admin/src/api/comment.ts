import request from './request';

export const commentApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/comments', { params }),
  stats: () => request.get<unknown, { pending: number; approved: number; rejected: number }>('/admin/comments/stats'),
  audit: (id: number, status: 1 | 2) => request.put<unknown, void>(`/admin/comments/${id}/audit`, { status }),
  batchAudit: (ids: number[], status: 1 | 2) => request.put<unknown, void>('/admin/comments/batch/audit', { ids, status }),
  remove: (id: number) => request.delete<unknown, void>(`/admin/comments/${id}`),
};

export const noticeApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/notices', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/notices/${id}`),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/notices', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/notices/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/notices/${id}`),
  publish: (id: number) => request.post<unknown, { pushedCount: number }>(`/admin/notices/${id}/publish`),
  recall: (id: number) => request.post<unknown, void>(`/admin/notices/${id}/recall`),
};
