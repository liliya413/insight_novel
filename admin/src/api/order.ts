import request from './request';

export const orderApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/orders', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/orders/${id}`),
  refund: (id: number) => request.put<unknown, void>(`/admin/orders/${id}/refund`),
};

export const vipPlanApi = {
  list: () => request.get<unknown, unknown[]>('/admin/vip-plans'),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/vip-plans', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/vip-plans/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/vip-plans/${id}`),
  setActive: (id: number, is_active: 0 | 1) => request.put<unknown, void>(`/admin/vip-plans/${id}/status`, { is_active }),
};
