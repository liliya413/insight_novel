<script setup lang="ts">
import { ref } from 'vue';
import { useUserStore } from '@/store/user';

// userStore：用户状态仓库，用于退出登录。
const userStore = useUserStore();
// nightMode：夜间模式开关状态。
const nightMode = ref(false);
// messagePush：消息推送开关状态。
const messagePush = ref(true);
// cacheSize：页面展示的本地缓存大小。
const cacheSize = ref('12.8MB');

// goProfile：跳转个人资料页。
function goProfile() {
  uni.navigateTo({ url: '/subpkg_user/profile/index' });
}

// clearStorage：清理本地缓存，并保留当前登录信息。
function clearStorage() {
  uni.showModal({
    title: '提示',
    content: '确认清理本地缓存？',
    success: (result) => {
      if (!result.confirm) return;
      const token = uni.getStorageSync('token');
      const userInfo = uni.getStorageSync('user_info');
      uni.clearStorageSync();
      if (token) uni.setStorageSync('token', token);
      if (userInfo) uni.setStorageSync('user_info', userInfo);
      cacheSize.value = '0KB';
      uni.showToast({ title: '已清理', icon: 'success' });
    },
  });
}

// logout：退出当前登录账号。
function logout() {
  uni.showModal({
    title: '提示',
    content: '确认退出登录？',
    success: async (result) => {
      if (!result.confirm) return;
      await userStore.logout();
      uni.switchTab({ url: '/pages/home/index' });
    },
  });
}
</script>

<template>
  <view class="settings">
    <view class="settings__group">
      <up-cell title="夜间模式" :border="false">
        <template #value>
          <up-switch v-model="nightMode" size="20" />
        </template>
      </up-cell>
      <up-cell title="阅读设置" is-link :border="false" />
      <up-cell title="字体设置" is-link :border="false" />
      <up-cell title="清除缓存" :value="cacheSize" is-link :border="false" clickable @click="clearStorage" />
      <up-cell title="消息推送" :border="false">
        <template #value>
          <up-switch v-model="messagePush" size="20" />
        </template>
      </up-cell>
      <up-cell title="隐私设置" is-link :border="false" />
      <up-cell title="关于我们" value="v1.0.0" is-link :border="false" />
    </view>

    <view class="settings__group">
      <up-cell title="个人资料" is-link :border="false" clickable @click="goProfile" />
    </view>

    <view v-if="userStore.isLoggedIn" class="settings__logout">
      <up-button text="退出登录" shape="circle" plain @click="logout" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.settings {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.settings__group {
  margin-bottom: 22rpx;
  border-radius: 8rpx;
  overflow: hidden;
  background: #fff;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.settings__logout {
  margin-top: 48rpx;
}
</style>
