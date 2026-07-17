<script setup lang="ts">
import { ref, onMounted, computed } from 'vue';
import { onShow } from '@dcloudio/uni-app';
import { categoryApi, bookApi } from '@/api/index';

// categories：分类列表数据。
const categories = ref<Array<Record<string, unknown>>>([]);
// activeCategory：当前选中的分类 ID。
const activeCategory = ref<number | null>(null);
// list：当前分类下的书籍列表。
const list = ref<Array<Record<string, unknown>>>([]);
// page：当前分页页码。
const page = ref(1);
// finished：是否已经加载完全部书籍。
const finished = ref(false);
// loading：书籍列表加载状态。
const loading = ref(false);
// cardColors：分类卡片淡色背景配置。
const cardColors = ['#eef5ff', '#fff1f1', '#eefbf3', '#f2eeff', '#eef7ff', '#fff7eb', '#f4f7fb'];
// activeCategoryInfo：当前分类的完整信息。
const activeCategoryInfo = computed(() => categories.value.find((item) => Number(item.id) === activeCategory.value) || null);

// fetchCategories：加载分类列表并默认选中第一项。
async function fetchCategories() {
  try {
    categories.value = (await categoryApi.list()) as Array<Record<string, unknown>>;
    const cachedId = Number(uni.getStorageSync('active_category_id') || 0);
    const hasCachedCategory = categories.value.some((item) => Number(item.id) === cachedId);
    if (hasCachedCategory) {
      activeCategory.value = cachedId;
      uni.removeStorageSync('active_category_id');
    } else if (categories.value.length) {
      activeCategory.value = Number(categories.value[0].id);
    }
    await fetchBooks(true);
  } catch {
    categories.value = [];
    list.value = [];
  }
}

// fetchBooks：按当前分类分页加载书籍列表。
async function fetchBooks(reset = false) {
  if (loading.value) return;
  loading.value = true;
  try {
    if (reset) {
      page.value = 1;
      finished.value = false;
      list.value = [];
    }
    if (finished.value) return;
    const res = await bookApi.list({
      categoryId: activeCategory.value,
      current: page.value,
      pageSize: 20,
    });
    const rows = res.list as Array<Record<string, unknown>>;
    list.value = list.value.concat(rows);
    if (rows.length < 20) finished.value = true;
    page.value++;
  } catch {
    if (reset) list.value = [];
    finished.value = true;
  } finally {
    loading.value = false;
  }
}

// selectCategory：切换分类并重新加载第一页书籍。
function selectCategory(id: number) {
  if (!id || id === activeCategory.value) return;
  activeCategory.value = id;
  void fetchBooks(true);
}

// syncHomeCategory：同步首页点击分类时缓存的分类 ID。
function syncHomeCategory() {
  const cachedId = Number(uni.getStorageSync('active_category_id') || 0);
  if (!cachedId || !categories.value.length || cachedId === activeCategory.value) return;
  activeCategory.value = cachedId;
  uni.removeStorageSync('active_category_id');
  void fetchBooks(true);
}

// gotoBook：跳转到书籍详情页。
function gotoBook(id: number) {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// gotoFilter：进入作品分类筛选页。
function gotoFilter() {
  const query = activeCategory.value ? `?categoryId=${activeCategory.value}` : '';
  uni.navigateTo({ url: `/subpkg_content/filter/index${query}` });
}

// getCardStyle：生成分类卡片背景色。
function getCardStyle(index: number) {
  return { background: cardColors[index % cardColors.length] };
}

// loadMoreBooks：分类内容区滚动到底部时加载下一页书籍。
function loadMoreBooks() {
  void fetchBooks();
}

onMounted(() => void fetchCategories());
onShow(syncHomeCategory);
</script>

<template>
  <view class="category">
    <view class="category__layout">
      <scroll-view scroll-y class="category__side">
        <view
          v-for="item in categories"
          :key="String(item.id)"
          :class="['side-item', activeCategory === Number(item.id) && 'side-item--active']"
          @tap="selectCategory(Number(item.id))"
        >
          {{ item.name }}
        </view>
      </scroll-view>

      <scroll-view scroll-y class="category__content" @scrolltolower="loadMoreBooks">
        <view v-if="activeCategoryInfo" class="category-card" :style="getCardStyle(categories.findIndex((item) => Number(item.id) === activeCategory))">
          <view>
            <text class="category-card__name">{{ activeCategoryInfo.name }}</text>
            <text class="category-card__count">{{ activeCategoryInfo.book_count || list.length || 0 }}本书</text>
          </view>
          <up-image v-if="activeCategoryInfo.icon" :src="String(activeCategoryInfo.icon)" width="92rpx" height="92rpx" radius="12rpx" mode="aspectFit" />
          <view v-else class="category-card__mark"></view>
        </view>

        <view class="category__tools">
          <text>全部作品</text>
          <button class="category__filter" @tap="gotoFilter">筛选</button>
        </view>

        <up-empty v-if="!list.length && !loading" text="该分类暂无作品" mode="data" />

        <view v-for="book in list" :key="String(book.id)" class="book" @tap="gotoBook(Number(book.id))">
          <up-image v-if="book.cover_image" :src="String(book.cover_image)" width="108rpx" height="146rpx" radius="8rpx" mode="aspectFill" />
          <view v-else class="book__cover">暂无</view>
          <view class="book__info">
            <text class="book__title">{{ book.title }}</text>
            <text class="book__meta">{{ book.author_name || '-' }} · {{ book.category_name || '-' }}</text>
            <text class="book__desc">{{ book.description || '暂无简介' }}</text>
          </view>
        </view>

        <view class="category__loading">
          <up-loading-icon v-if="loading" text="加载中" />
          <text v-else-if="finished && list.length">没有更多了</text>
        </view>
      </scroll-view>
    </view>
    <app-tabbar current="category" />
  </view>
</template>

<style scoped lang="scss">
.category {
  min-height: 100vh;
  padding-bottom: 140rpx;
  background: #f6f7fb;
}

.category__layout {
  display: grid;
  grid-template-columns: 164rpx 1fr;
  height: calc(100vh - 140rpx);
}

.category__side {
  height: 100%;
  background: #f1f3f7;
}

.side-item {
  position: relative;
  min-height: 88rpx;
  padding: 0 20rpx;
  display: flex;
  align-items: center;
  color: #697386;
  font-size: 26rpx;
  word-break: break-all;
}

.side-item--active {
  background: #ffffff;
  color: #151923;
  font-weight: 800;
}

.side-item--active::before {
  content: '';
  position: absolute;
  left: 0;
  top: 26rpx;
  width: 6rpx;
  height: 36rpx;
  border-radius: 8rpx;
  background: #111827;
}

.category__content {
  height: 100%;
  padding: 22rpx 22rpx 40rpx;
  box-sizing: border-box;
}

.category-card {
  height: 120rpx;
  padding: 0 24rpx;
  border-radius: 8rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
  overflow: hidden;
}

.category-card__name,
.category-card__count {
  display: block;
}

.category-card__name {
  color: #252933;
  font-size: 31rpx;
  font-weight: 900;
}

.category-card__count {
  margin-top: 8rpx;
  color: #8a93a3;
  font-size: 22rpx;
}

.category-card__mark {
  width: 86rpx;
  height: 54rpx;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.72);
  transform: rotate(-18deg);
}

.category__tools {
  margin: 26rpx 0 8rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.category__tools text {
  color: #161b22;
  font-size: 30rpx;
  font-weight: 900;
}

.category__filter {
  min-width: 104rpx;
  height: 54rpx;
  padding: 0 22rpx;
  border-radius: 27rpx;
  background: #111827;
  color: #ffffff;
  font-size: 23rpx;
  line-height: 54rpx;
}

.category__filter::after {
  border: 0;
}

.book {
  display: flex;
  padding: 20rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.book__cover {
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

.book__info {
  flex: 1;
  min-width: 0;
  padding-left: 18rpx;
}

.book__title,
.book__meta,
.book__desc {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
}

.book__title {
  white-space: nowrap;
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
}

.book__meta {
  margin-top: 8rpx;
  white-space: nowrap;
  color: #7a8494;
  font-size: 23rpx;
}

.book__desc {
  margin-top: 10rpx;
  color: #8d95a3;
  font-size: 23rpx;
  line-height: 1.5;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.category__loading {
  min-height: 72rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #9aa2af;
  font-size: 24rpx;
}
</style>
