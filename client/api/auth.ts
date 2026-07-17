import { http, uploadFile } from '@/utils/request';
import type { UserInfo } from '@/utils/auth';

export const authApi = {
  wxLogin: (data: { code: string }) =>
    http.post<{ token: string; userInfo: Record<string, unknown> }>('/auth/wx-login', data),
  sendSms: (phone: string) => http.post<{ code: string }>('/auth/sms', { phone }),
  phoneLogin: (data: { phone: string; code?: string; password?: string }) =>
    http.post<{ token: string; userInfo: Record<string, unknown> }>('/auth/phone-login', data),
  refresh: () => http.post<{ token: string }>('/auth/refresh'),
  logout: () => http.post<void>('/auth/logout'),
};

export const userApi = {
  profile: () => http.get<Record<string, unknown>>('/user/profile'),
  center: () => http.get<{ userInfo: UserInfo; stats: Record<string, number> }>('/user/center'),
  updateProfile: (data: Record<string, unknown>) => http.put<void>('/user/profile', data),
  updateAvatar: (avatar: string) => http.put<void>('/user/avatar', { avatar }),
  // uploadAvatar：把微信 chooseAvatar 返回的临时头像上传到后端，并由后端转存到 COS 的 avatar 目录。
  uploadAvatar: (filePath: string) =>
    uploadFile<{ url: string; avatar: string; userInfo: UserInfo; key: string; path: string }>({
      url: '/user/avatar/upload',
      filePath,
      name: 'file',
    }),
};
