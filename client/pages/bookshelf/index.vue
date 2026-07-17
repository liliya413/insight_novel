<script setup lang="ts">
import { ref, computed } from 'vue';
import { onShow } from '@dcloudio/uni-app';
import { storeToRefs } from 'pinia';
import { useBookshelfStore } from '@/store/bookshelf';
import { useFavoriteStore } from '@/store/favorite';
import { useUserStore } from '@/store/user';
import { formatDateTime } from '@/utils/format';

// favoriteStore：收藏状态仓库，用于展示收藏 tab。
const favoriteStore = useFavoriteStore();

// userStore：用户状态仓库，用于判断是否登录。
const userStore = useUserStore();
// shelfStore：书架数据仓库。
const shelfStore = useBookshelfStore();
// list：书架列表数据。
const { list } = storeToRefs(shelfStore);
// favoriteList：收藏列表数据，单独用于收藏 tab 展示。
const { list: favoriteList } = storeToRefs(favoriteStore);
// tab：当前展示的书架视图。
const tab = ref<'shelf' | 'favorite'>('shelf');
// tabs：uView tabs 配置。
const tabs = [
  { name: '书架', key: 'shelf' },
  { name: '收藏', key: 'favorite' },
];
// displayList：根据当前 tab 返回书架或收藏列表。
const displayList = computed(() => (tab.value === 'favorite' ? favoriteList.value : list.value));
// emptyText：当前 tab 对应的空状态提示。
const emptyText = computed(() => (tab.value === 'favorite' ? '暂无收藏，去发现好书吧' : '书架为空，去发现好书吧'));
// todayMinutes：今日阅读分钟数展示值。
const todayMinutes = computed(() => Math.min(99, Math.max(0, list.value.length * 8)));

// refresh：页面显示时刷新书架数据，接口失败时保留当前页面状态。
async function refresh() {
  if (!userStore.isLoggedIn) return;
  try {
    await Promise.all([shelfStore.fetch(), favoriteStore.fetch()]);
  } catch {
    // ignore：后端不可用时保留当前页面状态。
  }
}

// changeTab：切换书架顶部视图。
function changeTab(item: { key?: 'shelf' | 'favorite'; index?: number }) {
  tab.value = item.key || (tabs[item.index || 0].key as 'shelf' | 'favorite');
}

// gotoLogin：跳转登录页。
function gotoLogin() {
  uni.navigateTo({ url: '/subpkg_user/login/index' });
}

// gotoBook：跳转书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// readChapter：继续阅读最近章节，没有章节则进入详情页。
function readChapter(item: Record<string, unknown>) {
  if (item.chapter_id) {
    uni.navigateTo({ url: `/subpkg_content/reader/index?bookId=${item.book_id}&chapterId=${item.chapter_id}` });
    return;
  }
  gotoBook(Number(item.book_id));
}

// gotoSearch：跳转搜索页。
function gotoSearch() {
  uni.navigateTo({ url: '/subpkg_content/search/index' });
}

onShow(() => void refresh());
</script>

<template>
  <view class="shelf">
    <view class="shelf__top">
      <text class="shelf__title">书架</text>
      <view class="shelf__actions">
        <button class="shelf__icon-btn" @tap="gotoSearch">
          <up-icon name="search" size="20" color="#252933" />
        </button>
        <button class="shelf__icon-btn">
          <up-icon name="list-dot" size="21" color="#252933" />
        </button>
      </view>
    </view>

    <view class="shelf__summary">
      <view>
        <text class="shelf__summary-main">今日已读 {{ todayMinutes }} 分钟</text>
        <text class="shelf__summary-sub">当前书架 {{ list.length }} 本</text>
      </view>
      <up-icon name="clock" color="#b07a37" size="24" />
    </view>

    <view class="shelf__tabs">
      <up-tabs :list="tabs" :current="tab === 'shelf' ? 0 : 1" line-width="34rpx" active-color="#111827" @click="changeTab" />
    </view>

    <view v-if="!userStore.isLoggedIn" class="shelf__empty">
      <up-empty text="请先登录" mode="permission" />
      <up-button type="primary" color="#111827" shape="circle" text="去登录" custom-style="width: 260rpx; margin-top: 24rpx;" @click="gotoLogin" />
    </view>

    <view v-else-if="!displayList.length" class="shelf__empty">
      <up-empty :text="emptyText" mode="list" />
    </view>

    <view v-else class="shelf__list">
      <view
        v-for="item in displayList"
        :key="`${tab}-${String(item.id)}`"
        class="shelf__item"
        @tap="tab === 'favorite' ? gotoBook(Number(item.book_id)) : readChapter(item)"
      >
        <up-image v-if="item.cover_image" :src="String(item.cover_image)" width="108rpx" height="146rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="shelf__cover">暂无</view>
        <view class="shelf__info">
          <text class="shelf__book-title">{{ item.title }}</text>
          <text class="shelf__chapter">
            {{ tab === 'favorite' ? '收藏时间' : '进度' }}：{{ tab === 'favorite' ? formatDateTime(String(item.created_at || '')) : (item.chapter_title || '尚未开始') }}
          </text>
          <text class="shelf__progress">
            {{ tab === 'favorite' ? '点击查看详情' : `已读 ${item.read_progress || 0} 字` }}
          </text>
        </view>
        <up-icon name="arrow-right" size="16" color="#c0c4cc" />
      </view>
    </view>
    <app-tabbar current="bookshelf" />
  </view>
</template>

<style scoped lang="scss">
.shelf {
  min-height: 100vh;
  padding: 28rpx 24rpx 150rpx;
  background: #f6f7fb;
}

.shelf__top {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.shelf__title {
  color: #161b22;
  font-size: 38rpx;
  font-weight: 900;
}

.shelf__actions {
  display: flex;
  align-items: center;
  gap: 14rpx;
}

.shelf__icon-btn {
  width: 58rpx;
  height: 58rpx;
  padding: 0;
  border-radius: 29rpx;
  background: #ffffff;
  display: flex;
  align-items: center;
  justify-content: center;
}

.shelf__icon-btn::after {
  border: 0;
}

.shelf__summary {
  margin-top: 26rpx;
  padding: 22rpx 24rpx;
  border-radius: 8rpx;
  background: linear-gradient(135deg, #fff5e8, #f7ead6);
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.shelf__summary-main,
.shelf__summary-sub {
  display: block;
}

.shelf__summary-main {
  color: #7a5638;
  font-size: 27rpx;
  font-weight: 800;
}

.shelf__summary-sub {
  margin-top: 8rpx;
  color: #a6815e;
  font-size: 22rpx;
}

.shelf__tabs {
  margin-top: 16rpx;
  background: transparent;
}

.shelf__empty {
  padding: 110rpx 32rpx 0;
}

.shelf__list {
  margin-top: 6rpx;
  padding: 0 22rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.shelf__item {
  display: flex;
  align-items: center;
  padding: 22rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.shelf__item:last-child {
  border-bottom: 0;
}

.shelf__cover {
  width: 108rpx;
  height: 146rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
  flex-shrink: 0;
}

.shelf__info {
  flex: 1;
  min-width: 0;
  padding: 0 18rpx;
}

.shelf__book-title,
.shelf__chapter,
.shelf__progress {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.shelf__book-title {
  color: #252933;
  font-size: 29rpx;
  font-weight: 900;
}

.shelf__chapter {
  margin-top: 12rpx;
  color: #5f6775;
  font-size: 23rpx;
}

.shelf__progress {
  margin-top: 8rpx;
  color: #9aa2af;
  font-size: 22rpx;
}
</style>
