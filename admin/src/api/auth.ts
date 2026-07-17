import request from './request';

export interface AdminLoginParams {
  username: string;
  password: string;
}

export interface AdminLoginResult {
  token: string;
  adminInfo: {
    id: number;
    username: string;
    nickname: string | null;
    avatar: string | null;
    role: 'super' | 'normal';
  };
}

export const authApi = {
  login: (data: AdminLoginParams) => request.post<unknown, AdminLoginResult>('/admin/auth/login', data),
  logout: () => request.post<unknown, void>('/admin/auth/logout'),
  info: () => request.get<unknown, AdminLoginResult['adminInfo']>('/admin/auth/info'),
  updatePassword: (data: { oldPassword: string; newPassword: string }) =>
    request.put<unknown, void>('/admin/auth/password', data),
  updateProfile: (data: { nickname?: string; avatar?: string }) =>
    request.put<unknown, void>('/admin/auth/profile', data),
};
