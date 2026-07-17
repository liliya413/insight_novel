const TOKEN_KEY = 'admin_token';
const ADMIN_INFO_KEY = 'admin_info';

export interface AdminInfo {
  id: number;
  username: string;
  nickname: string | null;
  avatar: string | null;
  role: 'super' | 'normal';
}

export function getToken(): string {
  return localStorage.getItem(TOKEN_KEY) || '';
}

export function setToken(token: string): void {
  localStorage.setItem(TOKEN_KEY, token);
}

export function clearToken(): void {
  localStorage.removeItem(TOKEN_KEY);
  localStorage.removeItem(ADMIN_INFO_KEY);
}

export function getAdminInfo(): AdminInfo | null {
  const raw = localStorage.getItem(ADMIN_INFO_KEY);
  if (!raw) return null;
  try {
    return JSON.parse(raw) as AdminInfo;
  } catch {
    return null;
  }
}

export function setAdminInfo(info: AdminInfo): void {
  localStorage.setItem(ADMIN_INFO_KEY, JSON.stringify(info));
}
