<script setup lang="ts">
import { ref, computed } from 'vue';
import { onLoad } from '@dcloudio/uni-app';
import { authorApi } from '@/api/index';
import { formatHot } from '@/utils/format';

// author：作者基础信息。
const author = ref<Record<string, unknown> | null>(null);
// books：作者作品列表。
const books = ref<Array<Record<string, unknown>>>([]);
// totalWords：作者作品总字数。
const totalWords = computed(() => books.value.reduce((sum, book) => sum + Number(book.word_count || 0), 0));
// totalViews：作者作品总阅读数。
const totalViews = computed(() => books.value.reduce((sum, book) => sum + Number(book.view_count || 0), 0));
// masterpiece：作者代表作。
const masterpiece = computed(() => books.value[0] || null);

// load：加载作者信息和作品列表。
async function load(id: number) {
  author.value = await authorApi.info(id);
  books.value = (await authorApi.books(id)) as Array<Record<string, unknown>>;
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

onLoad((opt) => {
  const id = Number(opt?.id);
  if (id) void load(id);
});
</script>

<template>
  <view v-if="author" class="author">
    <view class="author__header">
      <up-avatar
        :src="String(author.avatar || '')"
        :text="author.avatar ? '' : String(author.nickname || 'A').charAt(0)"
        size="62"
        bg-color="#e8f2ff"
        color="#1677ff"
      />
      <view class="author__info">
        <view class="author__name-line">
          <text class="author__name">{{ author.nickname }}</text>
          <text class="author__level">Lv5</text>
        </view>
        <text class="author__signature">{{ author.signature || '签约作者' }}</text>
      </view>
    </view>

    <view class="author__stats">
      <view class="stat">
        <text class="stat-num">{{ books.length }}</text>
        <text class="stat-label">作品</text>
      </view>
      <view class="stat">
        <text class="stat-num">{{ formatHot(totalWords) }}</text>
        <text class="stat-label">累计字数</text>
      </view>
      <view class="stat">
        <text class="stat-num">{{ formatHot(totalViews) }}</text>
        <text class="stat-label">粉丝</text>
      </view>
    </view>

    <view class="author__intro">
      <text class="section-title">代表作：{{ masterpiece?.title || '暂无' }}</text>
      <text class="author__intro-text">{{ author.signature || '阅文集团白金作家，擅长玄幻、东方奇幻题材。' }}</text>
    </view>

    <view class="author__list">
      <text class="section-title">全部作品</text>
      <view v-for="book in books" :key="String(book.id)" class="book" @tap="gotoBook(Number(book.id))">
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="96rpx" height="128rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="book__cover">暂无</view>
        <view class="book__info">
          <text class="book__title">{{ book.title }}</text>
          <text class="book__meta">{{ book.category_name || '-' }} · {{ Math.round(Number(book.word_count || 0) / 10000) }}万字</text>
        </view>
      </view>
      <up-empty v-if="!books.length" text="暂无作品" mode="list" />
    </view>
  </view>
  <view v-else class="author__loading">
    <up-loading-icon text="加载中" />
  </view>
</template>

<style scoped lang="scss">
.author {
  min-height: 100vh;
  padding: 30rpx 24rpx 40rpx;
  background: #f6f7fb;
}

.author__header {
  display: flex;
  align-items: center;
  gap: 24rpx;
  padding: 26rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.author__info {
  flex: 1;
  min-width: 0;
}

.author__name-line {
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.author__name {
  color: #252933;
  font-size: 32rpx;
  font-weight: 800;
}

.author__level {
  padding: 3rpx 10rpx;
  border-radius: 8rpx;
  background: #fff0d8;
  color: #c98525;
  font-size: 20rpx;
}

.author__signature {
  display: block;
  margin-top: 8rpx;
  color: #8a93a3;
  font-size: 24rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.author__stats {
  display: flex;
  margin-top: 22rpx;
  padding: 26rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.stat {
  flex: 1;
}

.stat-num {
  display: block;
  color: #252933;
  font-size: 30rpx;
  font-weight: 800;
}

.stat-label {
  margin-top: 6rpx;
  display: block;
  color: #8a93a3;
  font-size: 22rpx;
}

.author__intro {
  margin-top: 22rpx;
  padding: 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.section-title {
  display: block;
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
  margin-bottom: 14rpx;
}

.author__intro-text {
  color: #5f6775;
  font-size: 24rpx;
  line-height: 1.7;
}

.author__list {
  padding-top: 26rpx;
}

.book {
  display: flex;
  padding: 16rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.book__cover {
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

.book__info {
  flex: 1;
  min-width: 0;
  padding-left: 16rpx;
}

.book__title,
.book__meta {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book__title {
  font-size: 28rpx;
  color: #252933;
  font-weight: 800;
}

.book__meta {
  font-size: 23rpx;
  color: #8a93a3;
  margin-top: 8rpx;
}

.author__loading {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #ffffff;
}
</style>
