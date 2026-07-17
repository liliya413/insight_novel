import request from './request';

// bannerApi：轮播图相关接口。
export const bannerApi = {
  list: () => request.get<unknown, unknown[]>('/admin/banners'),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/banners', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/banners/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/banners/${id}`),
  setStatus: (id: number, is_active: 0 | 1) => request.put<unknown, void>(`/admin/banners/${id}/status`, { is_active }),
  batchSort: (items: Array<{ id: number; sort_order: number }>) =>
    request.put<unknown, void>('/admin/banners/sort', { items }),
};

// adminApi：管理员相关接口。
export const adminApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/admins', { params }),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/admins', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/admins/${id}`, data),
  setStatus: (id: number, status: 0 | 1) => request.put<unknown, void>(`/admin/admins/${id}/status`, { status }),
  resetPassword: (id: number, newPassword?: string) =>
    request.put<unknown, void>(`/admin/admins/${id}/reset-password`, { newPassword }),
  remove: (id: number) => request.delete<unknown, void>(`/admin/admins/${id}`),
};

// logApi：操作日志和登录日志接口。
export const logApi = {
  operation: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/logs/operation', { params }),
  login: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/logs/login', { params }),
};

// settingsApi：系统设置接口。
export const settingsApi = {
  list: () => request.get<unknown, unknown[]>('/admin/settings'),
  update: (items: Array<{ key: string; value: string }>) => request.put<unknown, void>('/admin/settings', { items }),
  clearCache: () => request.post<unknown, void>('/admin/settings/cache/clear'),
};

// reportApi：报表接口。
export const reportApi = {
  users: (params: Record<string, unknown>) => request.get<unknown, unknown>('/admin/report/users', { params }),
  content: (params: Record<string, unknown>) => request.get<unknown, unknown>('/admin/report/content', { params }),
  income: (params: Record<string, unknown>) => request.get<unknown, unknown>('/admin/report/income', { params }),
};

// uploadUrl：通用图片上传地址。
export const uploadUrl = '/api/admin/upload/image';
