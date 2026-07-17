<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { onReachBottom } from '@dcloudio/uni-app';
import { bookApi } from '@/api/index';

// list：新书列表数据。
const list = ref<Array<Record<string, unknown>>>([]);
// page：当前分页页码。
const page = ref(1);
// finished：是否已经加载完全部数据。
const finished = ref(false);
// loading：分页加载状态。
const loading = ref(false);

// fetch：分页加载新书列表。
async function fetch(reset = false) {
  if (loading.value) return;
  loading.value = true;
  try {
    if (reset) {
      page.value = 1;
      finished.value = false;
      list.value = [];
    }
    if (finished.value) return;
    const res = await bookApi.list({ orderBy: 'created_at', current: page.value, pageSize: 20 });
    const rows = res.list as Array<Record<string, unknown>>;
    list.value = list.value.concat(rows);
    if (rows.length < 20) finished.value = true;
    page.value++;
  } finally {
    loading.value = false;
  }
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

onMounted(() => void fetch(true));
onReachBottom(() => fetch());
</script>

<template>
  <view class="newbook">
    <view v-for="book in list" :key="String(book.id)" class="item" @tap="gotoBook(Number(book.id))">
      <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="108rpx" height="146rpx" radius="8rpx" mode="aspectFill" />
      <view v-else class="cover">暂无</view>
      <view class="info">
        <text class="title">{{ book.title }}</text>
        <text class="meta">{{ book.author_name || '-' }} · 连载更新中 · {{ Math.round(Number(book.word_count || 0) / 10000) }}万字</text>
        <text class="desc">{{ book.description || '暂无简介' }}</text>
      </view>
    </view>
    <view class="loading">
      <up-loading-icon v-if="loading" text="加载中" />
      <text v-else-if="finished && list.length">没有更多了</text>
      <up-empty v-else-if="!list.length" text="暂无新书" mode="list" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.newbook {
  min-height: 100vh;
  padding: 18rpx 24rpx 40rpx;
  background: #f6f7fb;
}

.newbook::before {
  content: '';
  display: block;
  height: 1rpx;
}

.item {
  display: flex;
  gap: 18rpx;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
  background: #ffffff;
}

.cover {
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

.info {
  flex: 1;
  min-width: 0;
}

.title,
.meta,
.desc {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
}

.title {
  white-space: nowrap;
  font-size: 29rpx;
  color: #252933;
  font-weight: 800;
}

.meta {
  white-space: nowrap;
  color: #7a8494;
  font-size: 23rpx;
  margin-top: 8rpx;
}

.desc {
  color: #8d95a3;
  font-size: 23rpx;
  line-height: 1.55;
  margin-top: 10rpx;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.loading {
  min-height: 72rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #9aa2af;
  font-size: 24rpx;
}
</style>
