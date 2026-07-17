<script setup lang="ts">
import { computed, ref } from 'vue';
import { onShow } from '@dcloudio/uni-app';
import { userApi } from '@/api/auth';
import { useUserStore } from '@/store/user';
import { formatDateTime } from '@/utils/format';

// userStore：用户状态仓库，提供登录态、用户资料和会员状态。
const userStore = useUserStore();
// stats：用户中心统计数据，对应顶部四个数字指标。
const stats = ref<Record<string, number>>({
  shelfCount: 0,
  favoriteCount: 0,
  historyCount: 0,
  commentCount: 0,
  unreadCount: 0,
});
// statItems：顶部统计项展示配置。
const statItems = [
  { key: 'shelfCount', label: '书架', url: '/pages/bookshelf/index', tab: true },
  { key: 'favoriteCount', label: '收藏', url: '/subpkg_user/favorite/index' },
  { key: 'historyCount', label: '历史', url: '/subpkg_user/history/index' },
  { key: 'unreadCount', label: '消息', url: '/pages/message/index', tab: true },
];
// menus：我的页面功能菜单配置。
const menus = [
  { icon: 'bell', label: '我的消息', url: '/pages/message/index', tab: true },
  { icon: 'chat', label: '我的评论', url: '/subpkg_user/comment/index' },
  { icon: 'clock', label: '阅读历史', url: '/subpkg_user/history/index' },
  { icon: 'star', label: '我的收藏', url: '/subpkg_user/favorite/index' },
  { icon: 'download', label: '下载管理', url: '/subpkg_user/download/index' },
  { icon: 'setting', label: '设置', url: '/subpkg_user/settings/index' },
  { icon: 'question-circle', label: '帮助与反馈', url: '/subpkg_user/help/index' },
];

// vipExpireTime：当前用户会员到期时间，兼容后端新旧字段命名。
const vipExpireTime = computed(() => userStore.userInfo?.vipExpireTime || userStore.userInfo?.vip_expire_time || null);
// vipExpireDate：会员到期时间的年月日展示文案。
const vipExpireDate = computed(() => (vipExpireTime.value ? formatDateTime(vipExpireTime.value, 'YYYY-MM-DD') : ''));
// vipCardDesc：VIP 卡片副标题，会员展示有效期，非会员展示开通权益。
const vipCardDesc = computed(() => (userStore.isVip && vipExpireDate.value ? `会员有效期至 ${vipExpireDate.value}` : '开通会员享全站畅读权益'));
// vipButtonText：VIP 卡片操作按钮文案，会员显示续费，非会员显示开通。
const vipButtonText = computed(() => (userStore.isVip ? '续费' : '开通'));

// gotoMenu：根据菜单类型跳转到 tabBar 或普通页面。
function gotoMenu(item: { url: string; tab?: boolean }) {
  if (item.tab) uni.switchTab({ url: item.url });
  else uni.navigateTo({ url: item.url });
}

// gotoLogin：跳转登录页。
function gotoLogin() {
  uni.navigateTo({ url: '/subpkg_user/login/index' });
}

// gotoProfile：跳转个人资料页。
function gotoProfile() {
  uni.navigateTo({ url: '/subpkg_user/profile/index' });
}

// gotoVip：跳转会员中心页。
function gotoVip() {
  uni.navigateTo({ url: '/subpkg_user/vip/index' });
}

// refresh：登录后刷新用户资料与用户中心统计。
async function refresh() {
  if (!userStore.isLoggedIn) return;
  try {
    const res = await userApi.center();
    userStore.setProfile(res.userInfo);
    stats.value = res.stats || stats.value;
  } catch {
    await userStore.fetchProfile();
  }
}

onShow(() => void refresh());
</script>

<template>
  <view class="user">
    <view v-if="!userStore.isLoggedIn" class="user__hero user__hero--guest" @tap="gotoLogin">
      <up-avatar text="登" size="64" bg-color="#ffffff" color="#111827" />
      <view class="user__identity">
        <text class="user__name">点击登录</text>
        <text class="user__sub">登录后同步书架与阅读进度</text>
      </view>
      <up-icon name="arrow-right" color="#ffffff" size="18" />
    </view>

    <view v-else class="user__hero">
      <view class="user__profile" @tap="gotoProfile">
        <up-avatar
          :src="userStore.userInfo?.avatar || ''"
          :text="userStore.userInfo?.avatar ? '' : String(userStore.userInfo?.nickname || '墨').charAt(0)"
          size="66"
          bg-color="#eef5ff"
          color="#111827"
        />
        <view class="user__identity">
          <view class="user__name-row">
            <text class="user__name">{{ userStore.userInfo?.nickname || '星见书友' }}</text>
            <up-tag :text="userStore.isVip ? 'VIP' : 'Lv0'" :type="userStore.isVip ? 'warning' : 'info'" size="mini" />
          </view>
          <text class="user__sub">ID: {{ userStore.userInfo?.id || '-' }}</text>
        </view>
        <up-icon name="arrow-right" color="#9aa2af" size="18" />
      </view>

      <view class="user__stats">
        <view v-for="item in statItems" :key="item.key" class="user__stat" @tap="gotoMenu(item)">
          <text class="user__stat-num">{{ stats[item.key] || 0 }}</text>
          <text class="user__stat-label">{{ item.label }}</text>
        </view>
      </view>
    </view>

    <view class="user__vip" @tap="gotoVip">
      <view>
        <text class="user__vip-title">VIP 会员中心</text>
        <text class="user__vip-desc">{{ vipCardDesc }}</text>
      </view>
      <button :class="['user__vip-btn', userStore.isVip && 'user__vip-btn--active']" @tap.stop="gotoVip">{{ vipButtonText }}</button>
    </view>

    <view class="user__menu">
      <up-cell
        v-for="m in menus"
        :key="m.label"
        :title="m.label"
        :icon="m.icon"
        is-link
        clickable
        :border="false"
        @click="gotoMenu(m)"
      />
    </view>

    <app-tabbar current="user" />
  </view>
</template>

<style scoped lang="scss">
.user {
  min-height: 100vh;
  padding: 28rpx 24rpx 150rpx;
  background: #f6f7fb;
}

.user__hero {
  background: #fff;
  border-radius: 8rpx;
  padding: 30rpx 28rpx 24rpx;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.user__hero--guest {
  display: flex;
  align-items: center;
  gap: 22rpx;
  background: linear-gradient(135deg, #202838, #111723);
}

.user__profile {
  display: flex;
  align-items: center;
  gap: 22rpx;
}

.user__identity {
  flex: 1;
  min-width: 0;
}

.user__name-row {
  display: flex;
  align-items: center;
  gap: 10rpx;
}

.user__name {
  max-width: 320rpx;
  color: #202431;
  font-size: 34rpx;
  font-weight: 800;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.user__sub {
  display: block;
  margin-top: 8rpx;
  color: #8d95a3;
  font-size: 24rpx;
}

.user__hero--guest .user__name,
.user__hero--guest .user__sub {
  color: #fff;
}

.user__stats {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  margin-top: 28rpx;
}

.user__stat {
  text-align: center;
}

.user__stat-num {
  display: block;
  color: #202431;
  font-size: 32rpx;
  font-weight: 800;
}

.user__stat-label {
  display: block;
  margin-top: 6rpx;
  color: #8a93a3;
  font-size: 23rpx;
}

.user__vip {
  margin-top: 22rpx;
  padding: 24rpx 28rpx;
  border-radius: 8rpx;
  background: linear-gradient(135deg, #1e2636, #111723);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.user__vip-title,
.user__vip-desc {
  display: block;
}

.user__vip-title {
  color: #ffd891;
  font-size: 30rpx;
  font-weight: 800;
}

.user__vip-desc {
  margin-top: 8rpx;
  color: rgba(255, 255, 255, 0.72);
  font-size: 23rpx;
}

.user__vip-btn {
  height: 56rpx;
  padding: 0 24rpx;
  border-radius: 28rpx;
  background: #f2c980;
  color: #111827;
  font-size: 23rpx;
  font-weight: 800;
  line-height: 56rpx;
}

.user__vip-btn--active {
  min-width: 112rpx;
  background: rgba(255, 216, 145, 0.18);
  color: #ffd891;
  border: 1rpx solid rgba(255, 216, 145, 0.52);
}

.user__vip-btn::after {
  border: 0;
}

.user__menu {
  margin-top: 22rpx;
  background: #fff;
  border-radius: 8rpx;
  overflow: hidden;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}
</style>
