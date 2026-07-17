<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { onLoad } from '@dcloudio/uni-app';
import { bookApi, categoryApi } from '@/api/index';

type BookStatus = 'serializing' | 'completed' | undefined;
type WordRange = 'all' | 'short' | 'medium' | 'long';

// categories：分类筛选项。
const categories = ref<Array<Record<string, unknown>>>([]);
// status：当前书籍状态筛选值。
const status = ref<BookStatus>(undefined);
// categoryId：当前分类筛选值。
const categoryId = ref<number | null>(null);
// wordRange：当前字数筛选值。
const wordRange = ref<WordRange>('all');
// list：筛选结果列表。
const list = ref<Array<Record<string, unknown>>>([]);
// statusOptions：书籍状态筛选配置。
const statusOptions: Array<{ label: string; value: BookStatus }> = [
  { label: '全部', value: undefined },
  { label: '连载', value: 'serializing' },
  { label: '完结', value: 'completed' },
];
// wordOptions：字数筛选配置。
const wordOptions: Array<{ label: string; value: WordRange }> = [
  { label: '全部', value: 'all' },
  { label: '30万字以下', value: 'short' },
  { label: '30-100万字', value: 'medium' },
  { label: '100万字以上', value: 'long' },
];

// init：初始化筛选项并加载列表。
async function init() {
  categories.value = (await categoryApi.list()) as Array<Record<string, unknown>>;
  void fetchList();
}

// fetchList：按筛选条件加载书籍列表。
async function fetchList() {
  const res = await bookApi.list({
    categoryId: categoryId.value,
    status: status.value,
    ...getWordRangeParams(),
    pageSize: 50,
    current: 1,
  });
  list.value = res.list as Array<Record<string, unknown>>;
}

// getWordRangeParams：把当前字数筛选转换成后端可识别的区间参数。
function getWordRangeParams(): Record<string, number> {
  if (wordRange.value === 'short') return { wordCountMax: 299999 };
  if (wordRange.value === 'medium') return { wordCountMin: 300000, wordCountMax: 1000000 };
  if (wordRange.value === 'long') return { wordCountMin: 1000001 };
  return {};
}

// selectCategory：切换分类筛选。
function selectCategory(id: number | null) {
  categoryId.value = id;
}

// selectStatus：切换状态筛选。
function selectStatus(value: BookStatus) {
  status.value = value;
}

// selectWordRange：切换字数筛选。
function selectWordRange(value: WordRange) {
  wordRange.value = value;
}

// resetFilter：重置全部筛选条件。
function resetFilter() {
  categoryId.value = null;
  status.value = undefined;
  wordRange.value = 'all';
  void fetchList();
}

// confirmFilter：确认筛选并刷新结果。
function confirmFilter() {
  void fetchList();
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

onLoad((options) => {
  const routeCategoryId = Number(options?.categoryId || 0);
  const routeStatus = String(options?.status || '');
  if (routeCategoryId) categoryId.value = routeCategoryId;
  if (routeStatus === 'serializing' || routeStatus === 'completed') status.value = routeStatus;
});
onMounted(() => void init());
</script>

<template>
  <view class="filter">
    <view class="filter__panel">
      <view class="filter__group">
        <text class="filter__label">作品分类</text>
        <view class="chips">
          <view :class="['chip', !categoryId && 'chip--active']" @tap="selectCategory(null)">全部</view>
          <view
            v-for="category in categories"
            :key="String(category.id)"
            :class="['chip', categoryId === Number(category.id) && 'chip--active']"
            @tap="selectCategory(Number(category.id))"
          >
            {{ category.name }}
          </view>
        </view>
      </view>

      <view class="filter__group">
        <text class="filter__label">状态</text>
        <view class="chips">
          <view
            v-for="item in statusOptions"
            :key="item.label"
            :class="['chip', status === item.value && 'chip--active']"
            @tap="selectStatus(item.value)"
          >
            {{ item.label }}
          </view>
        </view>
      </view>

      <view class="filter__group">
        <text class="filter__label">字数</text>
        <view class="chips">
          <view
            v-for="item in wordOptions"
            :key="item.value"
            :class="['chip', wordRange === item.value && 'chip--active']"
            @tap="selectWordRange(item.value)"
          >
            {{ item.label }}
          </view>
        </view>
      </view>

      <view class="filter__actions">
        <up-button text="重置" plain shape="circle" @click="resetFilter" />
        <up-button text="确定" type="primary" shape="circle" color="#111827" @click="confirmFilter" />
      </view>
    </view>

    <view v-if="list.length" class="filter__list">
      <view v-for="book in list" :key="String(book.id)" class="item" @tap="gotoBook(Number(book.id))">
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="96rpx" height="128rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="cover">暂无</view>
        <view class="info">
          <text class="title">{{ book.title }}</text>
          <text class="meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
        </view>
      </view>
    </view>
    <view v-else class="filter__empty">
      <up-empty text="暂无符合条件的作品" mode="search" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.filter {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.filter__panel {
  padding: 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.filter__group {
  margin-bottom: 26rpx;
}

.filter__label {
  display: block;
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
  margin-bottom: 16rpx;
}

.chips {
  display: flex;
  flex-wrap: wrap;
  gap: 14rpx;
}

.chip {
  max-width: 220rpx;
  padding: 12rpx 24rpx;
  border-radius: 8rpx;
  background: #f4f6f8;
  color: #5f6775;
  font-size: 24rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.chip--active {
  background: #111827;
  color: #ffffff;
}

.filter__actions {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 18rpx;
}

.filter__list {
  margin-top: 16rpx;
  padding: 0 22rpx;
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

.meta {
  color: #7a8494;
  font-size: 23rpx;
  margin-top: 8rpx;
}

.filter__empty {
  padding-top: 120rpx;
}
</style>
