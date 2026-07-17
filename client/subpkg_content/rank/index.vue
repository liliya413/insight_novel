<script setup lang="ts">
import { ref, onMounted, computed } from 'vue';
import { bookApi } from '@/api/index';
import { formatHot } from '@/utils/format';

type RankType = 'view' | 'rating' | 'completed' | 'new';

// type：当前排行榜类型。
const type = ref<RankType>('view');
// list：排行榜书籍列表。
const list = ref<Array<Record<string, unknown>>>([]);
// loading：排行榜加载状态。
const loading = ref(false);
// tabs：排行榜 tab 配置。
const tabs: Array<{ name: string; key: RankType }> = [
  { name: '热度榜', key: 'view' },
  { name: '评分榜', key: 'rating' },
  { name: '完结榜', key: 'completed' },
  { name: '新书榜', key: 'new' },
];
// currentIndex：当前排行榜 tab 下标。
const currentIndex = computed(() => Math.max(0, tabs.findIndex((item) => item.key === type.value)));

// fetchList：加载当前类型排行榜。
async function fetchList() {
  loading.value = true;
  try {
    list.value = (await bookApi.rank(type.value)) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// selectType：切换排行榜类型并重新加载。
function selectType(item: { key?: RankType; index?: number }) {
  const nextType = item.key || tabs[item.index || 0].key;
  if (nextType === type.value && list.value.length) return;
  type.value = nextType;
  void fetchList();
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// getRankValue：根据排行类型生成右侧热度文案。
function getRankValue(book: Record<string, unknown>) {
  if (type.value === 'rating') return `${book.rating || '0.0'}分`;
  if (type.value === 'completed') return '已完结';
  return `${formatHot(String(book.view_count || 0))}热度`;
}

onMounted(() => void fetchList());
</script>

<template>
  <view class="rank">
    <view class="rank__tabs">
      <up-tabs :list="tabs" :current="currentIndex" line-width="34rpx" active-color="#111827" @click="selectType" />
    </view>

    <up-loading-page :loading="loading && !list.length" loading-text="加载中" />

    <view v-if="list.length" class="rank__list">
      <view v-for="(book, index) in list" :key="String(book.id)" class="rank__item" @tap="gotoBook(Number(book.id))">
        <text :class="['rank__num', index < 3 && 'rank__num--hot']">{{ index + 1 }}</text>
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="88rpx" height="118rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="rank__cover">暂无</view>
        <view class="rank__info">
          <text class="rank__title">{{ book.title }}</text>
          <text class="rank__meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
          <text class="rank__desc">{{ book.description || '暂无简介' }}</text>
        </view>
        <text class="rank__hot">{{ getRankValue(book) }}</text>
      </view>
    </view>

    <view v-else-if="!loading" class="rank__empty">
      <up-empty text="暂无榜单数据" mode="list" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.rank {
  min-height: 100vh;
  background: #f6f7fb;
}

.rank__tabs {
  position: sticky;
  top: 0;
  z-index: 5;
  background: #ffffff;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.rank__list {
  margin: 20rpx 24rpx 40rpx;
  padding: 0 22rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.rank__item {
  display: flex;
  align-items: center;
  gap: 16rpx;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.rank__item:last-child {
  border-bottom: 0;
}

.rank__num {
  width: 34rpx;
  color: #8a93a3;
  font-size: 28rpx;
  font-weight: 900;
  text-align: center;
}

.rank__num--hot {
  color: #ff4d36;
}

.rank__cover {
  width: 88rpx;
  height: 118rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20rpx;
  flex-shrink: 0;
}

.rank__info {
  flex: 1;
  min-width: 0;
}

.rank__title,
.rank__meta,
.rank__desc {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
}

.rank__title {
  white-space: nowrap;
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
}

.rank__meta {
  margin-top: 7rpx;
  white-space: nowrap;
  color: #7a8494;
  font-size: 22rpx;
}

.rank__desc {
  margin-top: 8rpx;
  color: #9aa2af;
  font-size: 22rpx;
  line-height: 1.4;
  display: -webkit-box;
  -webkit-line-clamp: 1;
  -webkit-box-orient: vertical;
}

.rank__hot {
  width: 112rpx;
  text-align: right;
  color: #9aa2af;
  font-size: 22rpx;
}

.rank__empty {
  padding-top: 120rpx;
}
</style>
