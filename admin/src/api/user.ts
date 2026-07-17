import request from './request';

// UserUpdatePayload：后台编辑用户时允许提交的资料字段。
export interface UserUpdatePayload {
  nickname?: string | null;
  phone?: string | null;
  email?: string | null;
  avatar?: string | null;
  gender?: 0 | 1 | 2;
  signature?: string | null;
  role?: 'reader' | 'author';
  status?: 0 | 1;
}

export const userApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/users', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/users/${id}`),
  update: (id: number, data: UserUpdatePayload) => request.put<unknown, void>(`/admin/users/${id}`, data),
  orders: (id: number) => request.get<unknown, unknown[]>(`/admin/users/${id}/orders`),
  history: (id: number) => request.get<unknown, unknown[]>(`/admin/users/${id}/history`),
  comments: (id: number) => request.get<unknown, unknown[]>(`/admin/users/${id}/comments`),
  setStatus: (id: number, status: 0 | 1) => request.put<unknown, void>(`/admin/users/${id}/status`, { status }),
  setRole: (id: number, role: 'reader' | 'author') => request.put<unknown, void>(`/admin/users/${id}/role`, { role }),
  resetPassword: (id: number, newPassword?: string) =>
    request.put<unknown, void>(`/admin/users/${id}/reset-password`, { newPassword }),
  remove: (id: number) => request.delete<unknown, void>(`/admin/users/${id}`),
};

export const authorApi = {
  list: (params: Record<string, unknown>) => request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/authors', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/authors/${id}`),
  demote: (id: number) => request.put<unknown, void>(`/admin/authors/${id}/demote`),
};
