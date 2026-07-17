import { defineStore } from 'pinia';
import { ref } from 'vue';
import { authApi, AdminLoginParams } from '@/api/auth';
import {
  getToken,
  setToken,
  clearToken,
  getAdminInfo,
  setAdminInfo,
  AdminInfo,
} from '@/utils/auth';

export const useUserStore = defineStore('user', () => {
  const token = ref<string>(getToken());
  const adminInfo = ref<AdminInfo | null>(getAdminInfo());

  async function login(payload: AdminLoginParams): Promise<void> {
    const res = await authApi.login(payload);
    token.value = res.token;
    adminInfo.value = res.adminInfo;
    setToken(res.token);
    setAdminInfo(res.adminInfo);
  }

  async function fetchInfo(): Promise<AdminInfo | null> {
    const info = await authApi.info();
    adminInfo.value = info;
    setAdminInfo(info);
    return info;
  }

  async function logout(): Promise<void> {
    try {
      await authApi.logout();
    } catch {
      /* ignore */
    }
    token.value = '';
    adminInfo.value = null;
    clearToken();
  }

  return { token, adminInfo, login, fetchInfo, logout };
});
