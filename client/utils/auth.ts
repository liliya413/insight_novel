const TOKEN_KEY = 'token';
const USER_INFO_KEY = 'user_info';

export interface UserInfo {
  id: number;
  nickname?: string | null;
  avatar?: string | null;
  phone?: string | null;
  email?: string | null;
  gender?: number;
  signature?: string | null;
  role?: string;
  isVip?: boolean;
  vipExpireTime?: string | null;
  vip_expire_time?: string | null;
}

export function getToken(): string {
  return uni.getStorageSync(TOKEN_KEY) || '';
}

export function setToken(token: string): void {
  uni.setStorageSync(TOKEN_KEY, token);
}

export function clearToken(): void {
  uni.removeStorageSync(TOKEN_KEY);
  uni.removeStorageSync(USER_INFO_KEY);
}

export function getUserInfo(): UserInfo | null {
  const v = uni.getStorageSync(USER_INFO_KEY);
  if (!v) return null;
  return v as UserInfo;
}

export function setUserInfo(info: UserInfo): void {
  uni.setStorageSync(USER_INFO_KEY, info);
}

export function checkLogin(redirect = true): boolean {
  if (getToken()) return true;
  if (redirect) {
    uni.navigateTo({ url: '/subpkg_user/login/index' });
  }
  return false;
}
