<script setup lang="ts">
defineProps<{
  // book：书籍基础信息，兼容后端列表接口返回的动态字段。
  book: Record<string, unknown>;
  // layout：卡片布局方向，horizontal 用于列表，vertical 用于横滑书籍。
  layout?: 'horizontal' | 'vertical';
}>();
</script>

<template>
  <view :class="['book-card', `book-card--${layout || 'horizontal'}`]">
    <up-image
      v-if="book.cover_image"
      :src="String(book.cover_image)"
      :width="layout === 'vertical' ? '156rpx' : '108rpx'"
      :height="layout === 'vertical' ? '210rpx' : '146rpx'"
      radius="8rpx"
      mode="aspectFill"
    />
    <view v-else class="book-card__cover" :class="{ 'book-card__cover--vertical': layout === 'vertical' }">
      <text>暂无</text>
    </view>

    <view class="book-card__info">
      <view class="book-card__title">{{ book.title }}</view>
      <view class="book-card__meta">
        <text>{{ book.author_name || '-' }}</text>
        <text v-if="book.category_name"> · {{ book.category_name }}</text>
      </view>
      <view v-if="book.description" class="book-card__desc">{{ book.description }}</view>
      <view class="book-card__footer">
        <text v-if="book.word_count" class="book-card__tag">{{ Math.round(Number(book.word_count) / 10000) }}万字</text>
        <text v-if="book.status === 'completed'" class="book-card__tag book-card__tag--done">完结</text>
        <text v-else-if="book.status === 'serializing'" class="book-card__tag">连载</text>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.book-card {
  display: flex;
  padding: 20rpx 0;
  background: transparent;
  border-bottom: 1rpx solid #edf0f5;
}

.book-card--vertical {
  width: 156rpx;
  flex-direction: column;
  padding: 0;
  border-bottom: 0;
}

.book-card__cover {
  width: 108rpx;
  height: 146rpx;
  flex-shrink: 0;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
  overflow: hidden;
}

.book-card__cover--vertical {
  width: 156rpx;
  height: 210rpx;
}

.book-card__info {
  flex: 1;
  min-width: 0;
  padding-left: 18rpx;
  display: flex;
  flex-direction: column;
}

.book-card--vertical .book-card__info {
  width: 100%;
  padding-left: 0;
  padding-top: 12rpx;
}

.book-card__title {
  width: 100%;
  font-size: 28rpx;
  font-weight: 800;
  color: #202431;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book-card--vertical .book-card__title {
  font-size: 25rpx;
}

.book-card__meta {
  width: 100%;
  color: #7a8494;
  font-size: 23rpx;
  margin-top: 8rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book-card--vertical .book-card__meta {
  font-size: 21rpx;
  margin-top: 4rpx;
}

.book-card__desc {
  color: #8d95a3;
  font-size: 23rpx;
  line-height: 1.55;
  margin-top: 10rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.book-card__footer {
  display: flex;
  flex-wrap: wrap;
  gap: 10rpx;
  margin-top: auto;
  padding-top: 12rpx;
}

.book-card--vertical .book-card__desc,
.book-card--vertical .book-card__footer {
  display: none;
}

.book-card__tag {
  padding: 4rpx 10rpx;
  border-radius: 8rpx;
  background: #f2f4f7;
  color: #7a8494;
  font-size: 20rpx;
}

.book-card__tag--done {
  background: #edf8f3;
  color: #18a76f;
}
</style>
