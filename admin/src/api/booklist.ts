import request from './request';

export const booklistApi = {
  list: (params?: Record<string, unknown>) => request.get<unknown, unknown[]>('/admin/booklists', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/booklists/${id}`),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/booklists', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/booklists/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/booklists/${id}`),
  setActive: (id: number, is_active: 0 | 1) => request.put<unknown, void>(`/admin/booklists/${id}/status`, { is_active }),
};
