<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { bookApi, booklistApi } from '@/api/index';
import { formatHot } from '@/utils/format';

// booklists：后台配置的书单列表。
const booklists = ref<Array<Record<string, unknown>>>([]);
// fallbackBooks：未配置书单时使用推荐小说兜底。
const fallbackBooks = ref<Array<Record<string, unknown>>>([]);
// tabs：书单推荐顶部分类。
const tabs = [
  { label: '热门书单', type: 'hot' },
  { label: '官方书单', type: 'official' },
  { label: '用户书单', type: 'user' },
];
// activeTab：当前书单分类下标。
const activeTab = ref(0);

// fetch：优先加载后台书单，未配置时使用推荐小说兜底。
async function fetch() {
  booklists.value = (await booklistApi.list(tabs[activeTab.value].type)) as Array<Record<string, unknown>>;
  if (!booklists.value.length) {
    fallbackBooks.value = (await bookApi.recommend()) as Array<Record<string, unknown>>;
  }
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// switchTab：切换书单类型并重新加载后台数据。
function switchTab(index: number) {
  activeTab.value = index;
  void fetch();
}

onMounted(() => void fetch());
</script>

<template>
  <view class="booklist">
    <view class="booklist__tabs">
      <text
        v-for="(item, index) in tabs"
        :key="item.type"
        :class="['booklist__tab', activeTab === index && 'booklist__tab--active']"
        @tap="switchTab(index)"
      >
        {{ item.label }}
      </text>
    </view>

    <view v-if="booklists.length" class="booklist__groups">
      <view v-for="item in booklists" :key="String(item.id)" class="book-group">
        <view class="book-group__covers">
          <up-image
            v-for="book in (item.books as Array<Record<string, unknown>> || []).slice(0, 3)"
            :key="String(book.id)"
            :src="String(book.cover_image || '')"
            width="78rpx"
            height="104rpx"
            radius="6rpx"
            mode="aspectFill"
          />
        </view>
        <view class="book-group__info">
          <text class="book-group__title">{{ item.title }}</text>
          <text class="book-group__meta">{{ Array.isArray(item.books) ? item.books.length : 0 }}本 · {{ formatHot(String(item.collect_count || 0)) }}人收藏</text>
        </view>
      </view>

      <view v-for="book in fallbackBooks" :key="String(book.id)" class="book-row" @tap="gotoBook(Number(book.id))">
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="94rpx" height="126rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="book-row__cover">暂无</view>
        <view class="book-row__info">
          <text class="book-row__title">{{ book.title }}</text>
          <text class="book-row__meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
        </view>
      </view>
    </view>

    <view v-else-if="fallbackBooks.length" class="booklist__groups">
      <view v-for="book in fallbackBooks" :key="String(book.id)" class="book-row" @tap="gotoBook(Number(book.id))">
        <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="94rpx" height="126rpx" radius="8rpx" mode="aspectFill" />
        <view v-else class="book-row__cover">暂无</view>
        <view class="book-row__info">
          <text class="book-row__title">{{ book.title }}</text>
          <text class="book-row__meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
        </view>
      </view>
    </view>

    <view v-else class="booklist__empty">
      <up-empty text="暂无推荐书单" mode="list" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.booklist {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.booklist__tabs {
  display: flex;
  gap: 40rpx;
  margin-bottom: 24rpx;
}

.booklist__tab {
  position: relative;
  color: #7a8494;
  font-size: 26rpx;
  padding-bottom: 12rpx;
}

.booklist__tab--active {
  color: #161b22;
  font-weight: 800;
}

.booklist__tab--active::after {
  content: '';
  position: absolute;
  left: 0;
  bottom: 0;
  width: 30rpx;
  height: 6rpx;
  border-radius: 8rpx;
  background: #ff7b3d;
}

.book-group {
  display: flex;
  align-items: center;
  gap: 18rpx;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
  background: #ffffff;
}

.book-group__covers {
  width: 196rpx;
  display: flex;
  gap: 8rpx;
}

.book-group__info {
  flex: 1;
  min-width: 0;
}

.book-group__title,
.book-group__meta {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book-group__title {
  color: #252933;
  font-size: 29rpx;
  font-weight: 800;
}

.book-group__meta {
  margin-top: 10rpx;
  color: #8a93a3;
  font-size: 23rpx;
}

.book-row {
  display: flex;
  gap: 16rpx;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
  background: #ffffff;
}

.book-row__cover {
  width: 94rpx;
  height: 126rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #a1a8b3;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20rpx;
  flex-shrink: 0;
}

.book-row__info {
  flex: 1;
  min-width: 0;
}

.book-row__title,
.book-row__meta {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book-row__title {
  color: #252933;
  font-size: 28rpx;
  font-weight: 700;
}

.book-row__meta {
  margin-top: 8rpx;
  color: #8a93a3;
  font-size: 23rpx;
}

.booklist__empty {
  padding-top: 120rpx;
}
</style>
