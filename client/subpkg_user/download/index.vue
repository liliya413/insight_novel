<script setup lang="ts">
import { onMounted, ref } from 'vue';
import { downloadApi } from '@/api/index';
import { useUserStore } from '@/store/user';

// userStore：用户状态仓库，用于判断是否登录。
const userStore = useUserStore();
// downloadItems：离线下载任务列表。
const downloadItems = ref<Array<Record<string, unknown>>>([]);
// loading：下载任务加载状态。
const loading = ref(false);

// fetchList：加载当前用户离线下载任务。
async function fetchList(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  loading.value = true;
  try {
    downloadItems.value = (await downloadApi.list()) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// gotoSearch：跳转到搜索页，方便用户寻找可阅读内容。
function gotoSearch(): void {
  uni.navigateTo({ url: '/subpkg_content/search/index' });
}

// removeItem：删除单条下载任务。
async function removeItem(id: number): Promise<void> {
  await downloadApi.remove(id);
  downloadItems.value = downloadItems.value.filter((item) => Number(item.id) !== id);
  uni.showToast({ title: '已删除', icon: 'success' });
}

// clearAll：清空全部离线下载任务。
async function clearAll(): Promise<void> {
  await downloadApi.clear();
  downloadItems.value = [];
  uni.showToast({ title: '已清空', icon: 'success' });
}

onMounted(() => void fetchList());
</script>

<template>
  <view class="download">
    <view v-if="!userStore.isLoggedIn" class="download__panel">
      <up-empty text="请先登录" mode="permission" />
    </view>

    <view v-else-if="!downloadItems.length && !loading" class="download__panel">
      <view class="download__icon">
        <up-icon name="download" size="34" color="#9aa2af" />
      </view>
      <text class="download__title">暂无下载内容</text>
      <text class="download__desc">在小说详情页点击离线缓存后会展示在这里</text>
      <up-button text="去找小说" type="primary" color="#111827" shape="circle" custom-style="width: 240rpx; margin-top: 30rpx;" @click="gotoSearch" />
    </view>

    <view v-else class="download__list">
      <view class="download__header">
        <text>共 {{ downloadItems.length }} 个章节</text>
        <button class="download__clear" @tap="clearAll">清空</button>
      </view>
      <view v-for="item in downloadItems" :key="String(item.id)" class="download__item">
        <up-image v-if="item.cover_image" :src="String(item.cover_image)" width="78rpx" height="104rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="download__cover">暂无</view>
        <view class="download__info">
          <text class="download__book">{{ item.book_title }}</text>
          <text class="download__chapter">{{ item.chapter_title || '整本缓存' }}</text>
          <text class="download__status">状态：{{ item.status === 'ready' ? '可离线阅读' : item.status }}</text>
        </view>
        <button class="download__remove" @tap="removeItem(Number(item.id))">删除</button>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.download {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.download__panel {
  min-height: 520rpx;
  padding: 56rpx 28rpx;
  border-radius: 8rpx;
  background: #fff;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.download__icon {
  width: 104rpx;
  height: 104rpx;
  border-radius: 52rpx;
  background: #f3f5f8;
  display: flex;
  align-items: center;
  justify-content: center;
}

.download__title {
  margin-top: 28rpx;
  color: #252933;
  font-size: 30rpx;
  font-weight: 800;
}

.download__desc {
  margin-top: 12rpx;
  color: #8d95a3;
  font-size: 24rpx;
}

.download__list {
  border-radius: 8rpx;
  background: #fff;
  padding: 0 22rpx 20rpx;
}

.download__header,
.download__item {
  display: flex;
  align-items: center;
}

.download__header {
  height: 78rpx;
  justify-content: space-between;
  color: #252933;
  font-size: 26rpx;
  font-weight: 700;
}

.download__item {
  gap: 16rpx;
  padding: 18rpx 0;
  border-top: 1rpx solid #edf0f5;
}

.download__cover {
  width: 78rpx;
  height: 104rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  font-size: 20rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.download__info {
  flex: 1;
  min-width: 0;
}

.download__book,
.download__chapter,
.download__status {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.download__book {
  color: #252933;
  font-size: 27rpx;
  font-weight: 800;
}

.download__chapter,
.download__status {
  margin-top: 7rpx;
  color: #7a8494;
  font-size: 22rpx;
}

.download__clear,
.download__remove {
  border: 0;
  background: #f4f6f8;
  color: #5f6775;
  font-size: 23rpx;
}

.download__clear::after,
.download__remove::after {
  border: 0;
}
</style>
