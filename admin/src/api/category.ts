import request from './request';

export const categoryApi = {
  list: () => request.get<unknown, unknown[]>('/admin/categories'),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/categories', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/categories/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/categories/${id}`),
  batchSort: (items: Array<{ id: number; sort_order: number }>) =>
    request.put<unknown, void>('/admin/categories/sort', { items }),
};

export const tagApi = {
  list: () => request.get<unknown, unknown[]>('/admin/tags'),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/tags', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/tags/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/tags/${id}`),
  setHot: (id: number, is_hot: 0 | 1) => request.put<unknown, void>(`/admin/tags/${id}/hot`, { is_hot }),
};
