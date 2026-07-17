<script setup lang="ts">
import { ref } from 'vue';
import { useUserStore } from '@/store/user';

// userStore：登录页用户状态仓库。
const userStore = useUserStore();
// wxLoading：微信登录中的状态。
const wxLoading = ref(false);
// agreed：用户是否已勾选协议。
const agreed = ref(false);
// agreeValues：uView 复选框组绑定值，包含 agree 表示已同意协议。
const agreeValues = ref<string[]>([]);

// onAgreeChange：同步协议勾选状态。
function onAgreeChange(value: string[]) {
  agreeValues.value = value;
  agreed.value = value.includes('agree');
}

// wxLogin：点击微信一键登录后调用微信登录 code，由后端换取业务登录态。
async function wxLogin() {
  if (wxLoading.value) return;
  if (!agreed.value) {
    uni.showToast({ title: '请先勾选用户协议和隐私政策', icon: 'none' });
    return;
  }

  wxLoading.value = true;
  try {
    await userStore.wxLogin();
    uni.showToast({ title: '登录成功', icon: 'success' });
    uni.switchTab({ url: '/pages/home/index' });
  } catch (err: unknown) {
    const msg = err instanceof Error ? err.message : '登录失败';
    uni.showToast({ title: msg, icon: 'none' });
  } finally {
    wxLoading.value = false;
  }
}
</script>

<template>
  <view class="login-page">
    <view class="login-page__bg"></view>
    <view class="login-page__mask"></view>

    <view class="login-page__content">
      <view class="login-page__brand">
        <view class="login-page__title">星见小说</view>
        <view class="login-page__subtitle">墨香伴读 · 故事随行</view>
      </view>

      <view class="login-page__footer">
        <button class="login-page__wx-btn" :loading="wxLoading" @tap="wxLogin">
          <text class="login-page__wx-icon">微信</text>
          <text>微信一键登录</text>
        </button>

        <view class="login-page__agree">
          <up-checkbox-group
            :modelValue="agreeValues"
            activeColor="#1677ff"
            shape="circle"
            placement="row"
            @change="onAgreeChange"
          >
            <up-checkbox name="agree" />
          </up-checkbox-group>
          <text class="login-page__agree-text">我已阅读并同意《用户协议》和《隐私政策》</text>
        </view>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.login-page {
  position: relative;
  min-height: 100vh;
  overflow: hidden;
  background: #f7f8fb;
}

.login-page__bg {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  background: url('@/assets/login-bg.jpg') center center / contain no-repeat;
}

.login-page__mask {
  position: absolute;
  inset: 0;
  background: linear-gradient(180deg, rgba(255, 255, 255, 0.12) 0%, rgba(255, 255, 255, 0.4) 52%, rgba(247, 248, 251, 0.94) 100%);
}

.login-page__content {
  position: relative;
  z-index: 1;
  min-height: 100vh;
  padding: 220rpx 40rpx 72rpx;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}

.login-page__brand {
  text-align: center;
  margin-top: 0;
}

.login-page__title {
  font-size: 60rpx;
  font-weight: 700;
  color: #111827;
  letter-spacing: 2rpx;
}

.login-page__subtitle {
  margin-top: 14rpx;
  font-size: 24rpx;
  color: #81899a;
  letter-spacing: 3rpx;
}

.login-page__footer {
  padding-bottom: 20rpx;
}

.login-page__wx-btn {
  width: 100%;
  height: 112rpx;
  border-radius: 56rpx;
  background: linear-gradient(180deg, #1f2937 0%, #111827 100%);
  color: #fff;
  font-size: 32rpx;
  font-weight: 600;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 16rpx;
  box-shadow: 0 18rpx 34rpx rgba(17, 24, 39, 0.18);
}

.login-page__wx-icon {
  font-size: 24rpx;
  padding: 6rpx 10rpx;
  border-radius: 999rpx;
  background: rgba(255, 255, 255, 0.16);
}

.login-page__agree {
  margin-top: 24rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10rpx;
  color: #8b9099;
  font-size: 22rpx;
}

.login-page__agree-text {
  line-height: 34rpx;
}
</style>
