<script setup lang="ts">
import { onMounted, ref } from 'vue';
import { readHistoryApi } from '@/api/index';
import { useUserStore } from '@/store/user';
import { formatDateTime } from '@/utils/format';

// userStore：用户状态仓库，用于判断是否登录。
const userStore = useUserStore();
// list：阅读历史列表数据。
const list = ref<Array<Record<string, unknown>>>([]);

// fetch：加载当前用户阅读历史。
async function fetch(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  list.value = (await readHistoryApi.list()) as Array<Record<string, unknown>>;
}

// gotoBook：跳转到小说详情页。
function gotoBook(id: number): void {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// readChapter：继续阅读最近章节，没有章节则进入详情页。
function readChapter(item: Record<string, unknown>): void {
  if (item.chapter_id) {
    uni.navigateTo({ url: `/subpkg_content/reader/index?bookId=${item.book_id}&chapterId=${item.chapter_id}` });
    return;
  }
  gotoBook(Number(item.book_id));
}

// clearHistory：清空当前用户阅读历史。
async function clearHistory(): Promise<void> {
  await readHistoryApi.clear();
  list.value = [];
  uni.showToast({ title: '已清空', icon: 'success' });
}

onMounted(() => void fetch());
</script>

<template>
  <view class="history">
    <view v-if="!userStore.isLoggedIn" class="history__empty">
      <up-empty text="请先登录查看阅读记录" mode="permission" />
    </view>
    <view v-else-if="!list.length" class="history__empty">
      <up-empty text="暂无阅读记录" mode="history" />
    </view>
    <view v-else class="history__list">
      <view v-for="item in list" :key="String(item.id)" class="item" @tap="readChapter(item)">
        <up-image v-if="item.cover_image" :src="String(item.cover_image)" width="96rpx" height="128rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="cover">暂无</view>
        <view class="info">
          <text class="title">{{ item.title }}</text>
          <text class="chapter">最近阅读：{{ item.chapter_title || '尚未开始' }}</text>
          <text class="meta">{{ item.author_name || '佚名' }} · {{ formatDateTime(item.created_at as string, 'MM-DD HH:mm') }}</text>
        </view>
      </view>
      <button class="history__clear" @tap="clearHistory">清空记录</button>
    </view>
  </view>
</template>

<style scoped lang="scss">
.history {
  min-height: 100vh;
  padding: 18rpx 24rpx 40rpx;
  background: #f6f7fb;
}

.history__empty {
  padding-top: 120rpx;
}

.history__list {
  padding: 0 22rpx 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.item {
  display: flex;
  gap: 16rpx;
  padding: 18rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.cover {
  width: 96rpx;
  height: 128rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20rpx;
  flex-shrink: 0;
}

.info {
  flex: 1;
  min-width: 0;
}

.title,
.chapter,
.meta {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.title {
  font-size: 28rpx;
  color: #252933;
  font-weight: 800;
}

.chapter {
  font-size: 23rpx;
  color: #5f6775;
  margin-top: 8rpx;
}

.meta {
  font-size: 22rpx;
  color: #9aa2af;
  margin-top: 8rpx;
}

.history__clear {
  width: 220rpx;
  height: 62rpx;
  line-height: 62rpx;
  margin: 28rpx auto 0;
  border-radius: 31rpx;
  background: #f4f6f8;
  color: #5f6775;
  font-size: 25rpx;
}

.history__clear::after {
  border: 0;
}
</style>
