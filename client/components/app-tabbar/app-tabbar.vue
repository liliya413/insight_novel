<script setup lang="ts">
defineProps<{
  // current：当前激活的底部导航标识。
  current: string;
}>();

// tabbarItems：底部导航配置，图标使用 uView 内置图标。
const tabbarItems = [
  { name: 'home', text: '首页', icon: 'home', activeIcon: 'home-fill', url: '/pages/home/index' },
  { name: 'category', text: '分类', icon: 'grid', activeIcon: 'grid-fill', url: '/pages/category/index' },
  { name: 'bookshelf', text: '书架', icon: 'bookmark', activeIcon: 'bookmark-fill', url: '/pages/bookshelf/index' },
  { name: 'message', text: '消息', icon: 'chat', activeIcon: 'chat-fill', url: '/pages/message/index' },
  { name: 'user', text: '我的', icon: 'account', activeIcon: 'account-fill', url: '/pages/user/index' },
];

// handleChange：切换底部导航页面。
function handleChange(name: string | number) {
  const target = tabbarItems.find((item) => item.name === name);
  if (!target) return;
  uni.switchTab({ url: target.url });
}
</script>

<template>
  <view class="app-tabbar">
    <up-tabbar
      :value="current"
      active-color="#111827"
      inactive-color="#a1a8b3"
      background-color="#ffffff"
      animation-type="scale"
      icon-scale="1.12"
      :fixed="true"
      :placeholder="true"
      :safe-area-inset-bottom="true"
      @change="handleChange"
    >
      <up-tabbar-item
        v-for="item in tabbarItems"
        :key="item.name"
        :name="item.name"
        :text="item.text"
        :icon="item.icon"
        :active-icon="item.activeIcon"
      />
    </up-tabbar>
  </view>
</template>

<style scoped lang="scss">
.app-tabbar {
  position: relative;
  z-index: 20;
}

:deep(.u-tabbar) {
  border-top: 1rpx solid #eef1f5;
  box-shadow: 0 -10rpx 30rpx rgba(17, 24, 39, 0.04);
}
</style>
