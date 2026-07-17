import request from './request';

export const bookApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/books', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/books/${id}`),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/books', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/books/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/books/${id}`),
  setStatus: (id: number, status: string) => request.put<unknown, void>(`/admin/books/${id}/status`, { status }),
  setRecommended: (id: number, is_recommended: 0 | 1) =>
    request.put<unknown, void>(`/admin/books/${id}/recommend`, { is_recommended }),
};
