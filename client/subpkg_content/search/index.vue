<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { searchApi } from '@/api/index';

// keyword：当前搜索关键词。
const keyword = ref('');
// results：搜索结果列表。
const results = ref<Array<Record<string, unknown>>>([]);
// hot：热门搜索词列表。
const hot = ref<string[]>([]);
// history：用户搜索历史列表。
const history = ref<string[]>([]);
// timer：输入防抖定时器。
let timer: number | null = null;

// fetchHot：加载热门搜索词。
async function fetchHot() {
  hot.value = (await searchApi.hot()) as string[];
}

// fetchHistory：加载搜索历史，接口失败时展示空历史。
async function fetchHistory() {
  try {
    history.value = await searchApi.history();
  } catch {
    history.value = [];
  }
}

// onInput：同步输入内容并防抖搜索。
function onInput(value: string) {
  keyword.value = value;
  if (timer) clearTimeout(timer);
  timer = setTimeout(() => void doSearch(), 300) as unknown as number;
}

// doSearch：根据关键词执行搜索。
async function doSearch() {
  if (!keyword.value.trim()) {
    results.value = [];
    return;
  }
  const res = await searchApi.search(keyword.value.trim());
  results.value = res.list as Array<Record<string, unknown>>;
}

// selectKeyword：点击热词或历史词后搜索。
function selectKeyword(value: string) {
  keyword.value = value;
  void doSearch();
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// clearHistory：清空搜索历史。
async function clearHistory() {
  await searchApi.clearHistory();
  history.value = [];
}

onMounted(() => {
  void fetchHot();
  void fetchHistory();
});
</script>

<template>
  <view class="search">
    <view class="search__bar">
      <up-search
        :model-value="keyword"
        placeholder="搜索书名、作者"
        focus
        height="72rpx"
        bg-color="#f2f4f7"
        :show-action="false"
        @update:model-value="onInput"
        @search="doSearch"
      />
    </view>

    <view v-if="!results.length">
      <view v-if="history.length" class="section">
        <view class="section__header">
          <text>搜索历史</text>
          <up-icon name="trash" size="17" color="#a1a8b3" @click="clearHistory" />
        </view>
        <view class="tag-cloud">
          <view v-for="item in history" :key="item" class="tag" @tap="selectKeyword(item)">{{ item }}</view>
        </view>
      </view>

      <view class="section">
        <view class="section__header">
          <text>热门搜索</text>
        </view>
        <view v-if="hot.length" class="hot-list">
          <view v-for="(item, index) in hot" :key="item" class="hot-item" @tap="selectKeyword(item)">
            <text :class="['hot-item__num', index < 3 && 'hot-item__num--active']">{{ index + 1 }}</text>
            <text class="hot-item__text">{{ item }}</text>
          </view>
        </view>
        <up-empty v-else text="暂无热门搜索" mode="search" />
      </view>
    </view>

    <view v-else class="search__results">
      <view v-for="book in results" :key="String(book.id)" class="result" @tap="gotoBook(Number(book.id))">
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="112rpx" height="152rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="result__cover">暂无</view>
        <view class="result__info">
          <text class="result__title">{{ book.title }}</text>
          <text class="result__meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
          <text class="result__desc">{{ book.description || '暂无简介' }}</text>
        </view>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.search {
  min-height: 100vh;
  padding: 20rpx 24rpx 40rpx;
  background: #f6f7fb;
}

.search__bar {
  padding-bottom: 26rpx;
}

.section {
  margin-bottom: 34rpx;
  padding: 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.section__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 18rpx;
}

.section__header text {
  color: #252933;
  font-size: 29rpx;
  font-weight: 800;
}

.tag-cloud {
  display: flex;
  flex-wrap: wrap;
  gap: 14rpx;
}

.tag {
  max-width: 220rpx;
  padding: 12rpx 22rpx;
  border-radius: 8rpx;
  background: #f4f6f8;
  color: #4b5563;
  font-size: 24rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.search__results {
  padding: 0 22rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.hot-list {
  display: flex;
  flex-direction: column;
}

.hot-item {
  min-height: 64rpx;
  display: flex;
  align-items: center;
  gap: 18rpx;
}

.hot-item__num {
  width: 28rpx;
  color: #8a93a3;
  font-size: 25rpx;
  font-weight: 700;
}

.hot-item__num--active {
  color: #ff4d36;
}

.hot-item__text {
  flex: 1;
  color: #252933;
  font-size: 27rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.result {
  display: flex;
  gap: 18rpx;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.result:last-child {
  border-bottom: 0;
}

.result__cover {
  width: 112rpx;
  height: 152rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
  flex-shrink: 0;
}

.result__info {
  flex: 1;
  min-width: 0;
}

.result__title,
.result__meta,
.result__desc {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
}

.result__title {
  white-space: nowrap;
  color: #252933;
  font-size: 29rpx;
  font-weight: 800;
}

.result__meta {
  margin-top: 8rpx;
  color: #7a8494;
  font-size: 23rpx;
  white-space: nowrap;
}

.result__desc {
  margin-top: 10rpx;
  color: #8d95a3;
  font-size: 23rpx;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}
</style>
