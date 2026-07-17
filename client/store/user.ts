import { defineStore } from 'pinia';
import { ref, computed } from 'vue';
import { authApi, userApi } from '@/api/auth';
import { getToken, setToken, clearToken, getUserInfo, setUserInfo, UserInfo } from '@/utils/auth';

export const useUserStore = defineStore('user', () => {
  // token：当前用户登录凭证，优先从本地缓存恢复。
  const token = ref<string>(getToken());
  // userInfo：当前用户资料，登录后由后端返回并同步缓存。
  const userInfo = ref<UserInfo | null>(getUserInfo());

  // isLoggedIn：是否已经登录。
  const isLoggedIn = computed(() => !!token.value);
  // isVip：当前用户是否为 VIP。
  const isVip = computed(() => !!userInfo.value?.isVip);

  // wxLogin：调用微信登录接口获取 code，再交给后端换取业务登录态。
  async function wxLogin(): Promise<void> {
    const loginRes = await new Promise<UniApp.LoginRes>((resolve, reject) => {
      uni.login({
        provider: 'weixin',
        timeout: 10000,
        success: resolve,
        fail: (err) => reject(new Error(err.errMsg || 'uni.login 调用失败')),
      });
    });
    if (!loginRes.code) {
      throw new Error('获取微信 code 失败');
    }

    const res = await authApi.wxLogin({ code: loginRes.code });
    token.value = res.token;
    setToken(res.token);
    userInfo.value = res.userInfo as unknown as UserInfo;
    setUserInfo(res.userInfo as unknown as UserInfo);
  }

  // phoneLogin：手机号登录保留给已有功能模块使用，当前登录页不再展示入口。
  async function phoneLogin(payload: { phone: string; code?: string; password?: string }): Promise<void> {
    const res = await authApi.phoneLogin(payload);
    token.value = res.token;
    setToken(res.token);
    userInfo.value = res.userInfo as unknown as UserInfo;
    setUserInfo(res.userInfo as unknown as UserInfo);
  }

  // fetchProfile：重新拉取用户资料，常用于补全头像昵称后刷新缓存。
  async function fetchProfile(): Promise<void> {
    const res = await userApi.profile();
    userInfo.value = res as unknown as UserInfo;
    setUserInfo(res as unknown as UserInfo);
  }

  // setProfile：使用接口返回的最新资料直接同步用户状态和本地缓存。
  function setProfile(profile: UserInfo): void {
    userInfo.value = profile;
    setUserInfo(profile);
  }

  // logout：退出登录并清理本地缓存。
  async function logout(): Promise<void> {
    try {
      await authApi.logout();
    } catch {
      // ignore：退出时后端失败不影响本地清理。
    }
    token.value = '';
    userInfo.value = null;
    clearToken();
  }

  return { token, userInfo, isLoggedIn, isVip, wxLogin, phoneLogin, fetchProfile, setProfile, logout };
});
