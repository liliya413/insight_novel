<script setup lang="ts">
import { computed, ref } from 'vue';
import { onLoad, onPullDownRefresh, onShow } from '@dcloudio/uni-app';
import { bookApi, settingsApi } from '@/api/index';
import { formatHot } from '@/utils/format';

// HomeFeaturedItem：首页频道配置项。
interface HomeFeaturedItem {
  slot_index: number;
  channel_key: string;
  channel_label: string;
  book_id?: number | null;
  sort_order?: number;
  is_active?: number;
  book?: Record<string, unknown> | null;
}

// HomeData：首页接口返回数据。
interface HomeData {
  banners: Array<Record<string, unknown>>;
  categories: Array<Record<string, unknown>>;
  featured: HomeFeaturedItem[];
  recommended: Array<Record<string, unknown>>;
  hotRank: Array<Record<string, unknown>>;
  newRank: Array<Record<string, unknown>>;
}

// PublicSettings：公共站点配置。
interface PublicSettings {
  siteName: string;
  siteLogo: string;
}

// HomeCache：首页缓存结构，用于快速恢复上次成功加载的首屏数据。
interface HomeCache {
  home: HomeData;
  publicSettings: PublicSettings;
  activeChannel: number;
  updatedAt: number;
}

// HOME_CACHE_KEY：首页缓存 key，避免每次进入首页都等待接口返回。
const HOME_CACHE_KEY = 'home_cache_v1';
// HOME_CACHE_TTL：首页缓存有效期，过期后进入首页会后台刷新。
const HOME_CACHE_TTL = 3 * 60 * 1000;
// hasLoadedHome：首页是否已完成首次加载，用于减少 tab 切回重复请求。
const hasLoadedHome = ref(false);

// emptyHome：首页接口异常时的兜底数据。
const emptyHome: HomeData = { banners: [], categories: [], featured: [], recommended: [], hotRank: [], newRank: [] };
// home：首页聚合数据。
const home = ref<HomeData>(emptyHome);
// publicSettings：站点基础配置。
const publicSettings = ref<PublicSettings>({ siteName: '星见小说', siteLogo: '' });
// loading：首页加载状态。
const loading = ref(false);
// activeChannel：当前选中的频道位。
const activeChannel = ref(0);
// shortcutItems：首页快捷入口。
const shortcutItems = [
  { text: '排行', icon: 'level', color: '#ff6b4a', bg: '#fff1ed', url: '/subpkg_content/rank/index' },
  { text: '分类', icon: 'grid', color: '#28b17a', bg: '#edf9f4', tab: '/pages/category/index' },
  { text: '完本', icon: 'checkmark-circle', color: '#d99831', bg: '#fff6e7', url: '/subpkg_content/filter/index?status=completed' },
  { text: '新书', icon: 'file-text', color: '#2f7df6', bg: '#edf4ff', url: '/subpkg_content/newbook/index' },
  { text: '福利', icon: 'gift', color: '#d45b8d', bg: '#fff0f6', url: '/subpkg_content/hottag/index' },
];

// channelTabs：顶部频道标签，直接来自后台频道配置。
const channelTabs = computed(() => {
  const tabs = home.value.featured
    .filter((item) => Number(item.is_active ?? 1))
    .sort((a, b) => Number(a.slot_index) - Number(b.slot_index));
  return tabs.length ? tabs : [{ slot_index: 0, channel_key: 'recommend', channel_label: '推荐' }];
});

// mainBook：当前频道展示的主推荐书籍。
const mainBook = computed(() => {
  const currentSlot = channelTabs.value.find((item) => Number(item.slot_index) === activeChannel.value) || channelTabs.value[0];
  return currentSlot?.book || home.value.recommended[0] || home.value.hotRank[0] || null;
});

// currentFeatured：当前频道对应的配置项。
const currentFeatured = computed(() => {
  return channelTabs.value.find((item) => Number(item.slot_index) === activeChannel.value) || channelTabs.value[0] || null;
});

// todayBooks：今日推荐列表。
const todayBooks = computed(() => (home.value.recommended.length ? home.value.recommended : home.value.newRank).slice(0, 6));
// bannerList：轮播图列表。
const bannerList = computed(() => home.value.banners.filter((item) => item.image_url));

// readHomeCache：读取首页缓存，缓存异常时直接忽略。
function readHomeCache(): HomeCache | null {
  try {
    return uni.getStorageSync(HOME_CACHE_KEY) || null;
  } catch {
    return null;
  }
}

// writeHomeCache：写入首页缓存，提升二次进入首页的展示速度。
function writeHomeCache(): void {
  try {
    uni.setStorageSync(HOME_CACHE_KEY, {
      home: home.value,
      publicSettings: publicSettings.value,
      activeChannel: activeChannel.value,
      updatedAt: Date.now(),
    } as HomeCache);
  } catch {
    // 缓存失败不影响核心阅读流程。
  }
}

// restoreHomeCache：恢复首页缓存，让用户先看到上次成功加载的数据。
function restoreHomeCache(): HomeCache | null {
  const cache = readHomeCache();
  if (!cache?.home) return null;
  home.value = cache.home;
  publicSettings.value = cache.publicSettings || publicSettings.value;
  activeChannel.value = Number(cache.activeChannel || 0);
  return cache;
}

// fetchHome：拉取首页聚合数据。
async function fetchHome(showLoading = true): Promise<void> {
  if (showLoading) {
    loading.value = true;
  }
  try {
    home.value = (await bookApi.home()) as unknown as HomeData;
    if (!channelTabs.value.find((item) => Number(item.slot_index) === activeChannel.value)) {
      activeChannel.value = Number(channelTabs.value[0]?.slot_index ?? 0);
    }
  } catch {
    if (!todayBooks.value.length) {
      home.value = emptyHome;
      activeChannel.value = 0;
    }
  } finally {
    if (showLoading) {
      loading.value = false;
    }
  }
}

// fetchPublicSettings：拉取站点基础配置。
async function fetchPublicSettings(): Promise<void> {
  try {
    const data = (await settingsApi.publicInfo()) as Record<string, unknown>;
    publicSettings.value = {
      siteName: String(data.siteName || '星见小说'),
      siteLogo: String(data.siteLogo || ''),
    };
  } catch {
    publicSettings.value = { siteName: '星见小说', siteLogo: '' };
  }
}

// loadHomePage：首页统一加载入口，支持强制刷新和缓存优先。
async function loadHomePage(forceRefresh = false): Promise<void> {
  const cache = restoreHomeCache();
  const shouldRefresh = forceRefresh || !cache || Date.now() - Number(cache.updatedAt || 0) > HOME_CACHE_TTL;
  if (!shouldRefresh && hasLoadedHome.value) {
    uni.stopPullDownRefresh();
    return;
  }

  loading.value = !cache;
  try {
    await Promise.all([fetchHome(!cache), fetchPublicSettings()]);
    writeHomeCache();
    hasLoadedHome.value = true;
  } catch {
    if (!cache) {
      home.value = emptyHome;
      activeChannel.value = 0;
    }
  } finally {
    loading.value = false;
    uni.stopPullDownRefresh();
  }
}

// gotoSearch：跳转搜索页。
function gotoSearch(): void {
  uni.navigateTo({ url: '/subpkg_content/search/index' });
}

// gotoBook：跳转小说详情页。
function gotoBook(id: number): void {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// gotoCategory：跳转分类页并同步分类选中值。
function gotoCategory(id?: number): void {
  if (id) uni.setStorageSync('active_category_id', id);
  uni.switchTab({ url: '/pages/category/index' });
}

// gotoPage：快捷入口跳转。
function gotoPage(item: Record<string, unknown>): void {
  if (item.tab) {
    uni.switchTab({ url: String(item.tab) });
    return;
  }
  uni.navigateTo({ url: String(item.url) });
}

// gotoBanner：轮播图跳转。
function gotoBanner(item: Record<string, unknown>): void {
  const linkType = String(item.link_type || 'none');
  // target：轮播图配置的原始跳转目标，小说类型优先读取结构化的 book_id。
  const target = item.book_id ?? item.link_target;
  if (linkType === 'book') {
    // targetBookId：转换并校验后的目标小说 ID，避免生成 id=NaN 的页面地址。
    const targetBookId = Number(target);
    if (!Number.isInteger(targetBookId) || targetBookId <= 0) {
      uni.showToast({ title: '轮播图未配置有效小说', icon: 'none' });
      return;
    }
    gotoBook(targetBookId);
    return;
  }
  if (linkType === 'external' && target) {
    uni.navigateTo({ url: `/subpkg_content/search/index?url=${encodeURIComponent(String(target))}` });
  }
}

// getCover：获取封面地址。
function getCover(book: Record<string, unknown> | null): string {
  return String(book?.cover_image || '');
}

// onChannelTap：切换当前频道。
function onChannelTap(slotIndex: number): void {
  activeChannel.value = slotIndex;
}

onLoad(() => {
  void loadHomePage();
});
onShow(() => {
  if (hasLoadedHome.value) {
    void loadHomePage();
  }
});
onPullDownRefresh(() => {
  void loadHomePage(true);
});
</script>

<template>
  <view class="home">
    <view class="home__top">
      <view class="home__title-row">
        <view class="home__brand-wrap">
          <up-image v-if="publicSettings.siteLogo" :src="publicSettings.siteLogo" width="72rpx" height="72rpx" radius="10rpx" mode="aspectFit" />
          <text class="home__brand">{{ publicSettings.siteName }}</text>
        </view>
        <button class="home__search" @tap="gotoSearch">
          <up-icon name="search" size="18" color="#161b22" />
        </button>
      </view>
    </view>

    <up-loading-page :loading="loading && !todayBooks.length" loading-text="加载中" />

    <swiper v-if="bannerList.length" class="banner-swiper" circular autoplay indicator-dots indicator-color="rgba(255,255,255,.55)" indicator-active-color="#ffffff">
      <swiper-item v-for="item in bannerList" :key="String(item.id)" @tap="gotoBanner(item)">
        <up-image :src="String(item.image_url)" width="100%" height="300rpx" radius="8rpx" mode="aspectFill" />
      </swiper-item>
    </swiper>

    <scroll-view class="home__channels" scroll-x show-scrollbar="false">
      <view
        v-for="item in channelTabs"
        :key="String(item.slot_index)"
        :class="['home__channel', activeChannel === Number(item.slot_index) && 'home__channel--active']"
        @tap="onChannelTap(Number(item.slot_index))"
      >
        {{ item.channel_label }}
      </view>
    </scroll-view>

    <view v-if="mainBook" class="hero" @tap="gotoBook(Number(mainBook.id))">
      <view class="hero__info">
        <text class="hero__title">{{ mainBook.title }}</text>
        <text class="hero__desc">
          {{
            (currentFeatured?.book as Record<string, unknown> | undefined)?.description
              || mainBook.description
              || '追更热门小说，持续更新中。'
          }}
        </text>
        <view class="hero__meta">
          <text>{{ mainBook.author_name || '匿名作者' }}</text>
          <text>{{ formatHot(String(mainBook.view_count || 0)) }}热度</text>
        </view>
      </view>
      <up-image v-if="getCover(mainBook)" :src="getCover(mainBook)" width="174rpx" height="230rpx" radius="8rpx" mode="aspectFill" />
      <view v-else class="hero__cover">暂无封面</view>
    </view>

    <view class="shortcuts">
      <view v-for="item in shortcutItems" :key="item.text" class="shortcut" @tap="gotoPage(item)">
        <view class="shortcut__icon" :style="{ background: item.bg }">
          <up-icon :name="item.icon" :color="item.color" size="20" />
        </view>
        <text>{{ item.text }}</text>
      </view>
    </view>

    <view class="section">
      <view class="section__header">
        <view class="section__title">
          <up-icon name="fire" size="17" color="#ff5533" />
          <text>今日推荐</text>
        </view>
        <up-icon name="arrow-right" size="16" color="#a1a8b3" @click="gotoPage({ url: '/subpkg_content/booklist/index' })" />
      </view>
      <scroll-view v-if="todayBooks.length" scroll-x class="book-scroll">
        <view v-for="book in todayBooks" :key="String(book.id)" class="book-card" @tap="gotoBook(Number(book.id))">
          <up-image v-if="getCover(book)" :src="getCover(book)" width="154rpx" height="206rpx" radius="8rpx" mode="aspectFill" />
          <view v-else class="book-card__cover">暂无</view>
          <text class="book-card__title">{{ book.title }}</text>
          <text class="book-card__author">{{ book.author_name || '-' }}</text>
        </view>
      </scroll-view>
      <up-empty v-else text="暂无推荐" mode="data" />
    </view>

    <view class="section">
      <view class="section__header">
        <view class="section__title">
          <up-icon name="grid" size="17" color="#2f7df6" />
          <text>热门分类</text>
        </view>
        <up-icon name="arrow-right" size="16" color="#a1a8b3" @click="gotoCategory()" />
      </view>
      <view class="category-grid">
        <view v-for="item in home.categories.slice(0, 6)" :key="String(item.id)" class="category-chip" @tap="gotoCategory(Number(item.id))">
          <view class="category-chip__main">
            <up-image v-if="item.icon" :src="String(item.icon)" width="44rpx" height="44rpx" radius="8rpx" mode="aspectFit" />
            <text>{{ item.name }}</text>
          </view>
          <text class="category-chip__count">{{ item.book_count || 0 }}本</text>
        </view>
      </view>
    </view>

    <view class="section section--list">
      <view class="section__header">
        <view class="section__title">
          <up-icon name="level" size="17" color="#d99831" />
          <text>热度榜</text>
        </view>
        <up-icon name="arrow-right" size="16" color="#a1a8b3" @click="gotoPage({ url: '/subpkg_content/rank/index' })" />
      </view>
      <view v-for="(book, index) in home.hotRank.slice(0, 8)" :key="String(book.id)" class="rank-row" @tap="gotoBook(Number(book.id))">
        <text :class="['rank-row__num', index < 3 && 'rank-row__num--hot']">{{ index + 1 }}</text>
        <text class="rank-row__name">{{ book.title }}</text>
        <text class="rank-row__hot">{{ formatHot(String(book.view_count || 0)) }}热度</text>
      </view>
      <up-empty v-if="!home.hotRank.length && !loading" text="暂无榜单" mode="list" />
    </view>

    <app-tabbar current="home" />
  </view>
</template>

<style lang="scss" scoped>
.home {
  min-height: 100vh;
  padding: 28rpx 24rpx 150rpx;
  background: #f6f7fb;
}

.home__top {
  margin-bottom: 22rpx;
}

.home__title-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.home__brand-wrap {
  min-width: 0;
  display: flex;
  align-items: center;
  gap: 14rpx;
}

.home__brand {
  color: #161b22;
  font-size: 36rpx;
  font-weight: 800;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.home__search {
  width: 62rpx;
  height: 62rpx;
  padding: 0;
  border-radius: 31rpx;
  background: #ffffff;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.04);
}

.home__search::after {
  border: 0;
}

.home__channels {
  margin: 24rpx 0 18rpx;
  white-space: nowrap;
}

.home__channel {
  position: relative;
  display: inline-block;
  color: #8a93a3;
  font-size: 26rpx;
  padding: 0 18rpx 12rpx 0;
  margin-right: 16rpx;
}

.home__channel--active {
  color: #161b22;
  font-weight: 800;
}

.home__channel--active::after {
  content: '';
  position: absolute;
  left: 0;
  bottom: 0;
  width: 30rpx;
  height: 6rpx;
  border-radius: 8rpx;
  background: #ff7b3d;
}

.banner-swiper {
  height: 300rpx;
  margin-bottom: 24rpx;
  border-radius: 8rpx;
  overflow: hidden;
}

.hero {
  min-height: 286rpx;
  padding: 28rpx;
  border-radius: 8rpx;
  display: flex;
  align-items: center;
  gap: 24rpx;
  background: linear-gradient(135deg, #eef5ff 0%, #f8fafc 48%, #f3f0ff 100%);
  overflow: hidden;
}

.hero__cover {
  width: 174rpx;
  height: 230rpx;
  border-radius: 8rpx;
  background: rgba(255, 255, 255, 0.8);
  color: #9aa2af;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 24rpx;
  flex-shrink: 0;
}

.hero__info {
  flex: 1;
  min-width: 0;
}

.hero__title {
  display: block;
  color: #161b22;
  font-size: 40rpx;
  font-weight: 900;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.hero__desc {
  display: block;
  margin-top: 18rpx;
  color: #42526a;
  font-size: 25rpx;
  line-height: 1.6;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.hero__meta {
  margin-top: 22rpx;
  display: flex;
  flex-wrap: wrap;
  gap: 12rpx;
  color: #5f6775;
  font-size: 23rpx;
}

.shortcuts {
  margin: 28rpx 0;
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 14rpx;
}

.shortcut {
  min-width: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10rpx;
  color: #4b5563;
  font-size: 23rpx;
}

.shortcut__icon {
  width: 58rpx;
  height: 58rpx;
  border-radius: 8rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.section {
  margin-top: 28rpx;
}

.section--list {
  padding: 22rpx 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.section__header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 18rpx;
}

.section__title {
  display: flex;
  align-items: center;
  gap: 8rpx;
  color: #161b22;
  font-size: 30rpx;
  font-weight: 800;
}

.book-scroll {
  width: 100%;
  white-space: nowrap;
}

.book-card {
  display: inline-block;
  width: 154rpx;
  margin-right: 22rpx;
  vertical-align: top;
}

.book-card__cover {
  width: 154rpx;
  height: 206rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #9aa2af;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
}

.book-card__title,
.book-card__author {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.book-card__title {
  margin-top: 12rpx;
  color: #161b22;
  font-size: 25rpx;
  font-weight: 800;
}

.book-card__author {
  margin-top: 4rpx;
  color: #8a93a3;
  font-size: 21rpx;
}

.category-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 16rpx;
}

.category-chip {
  min-width: 0;
  padding: 22rpx 24rpx;
  border-radius: 8rpx;
  background: #ffffff;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.category-chip__main {
  min-width: 0;
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.category-chip__main text {
  color: #222832;
  font-size: 28rpx;
  font-weight: 800;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.category-chip__count {
  color: #a1a8b3;
  font-size: 22rpx;
  flex-shrink: 0;
}

.rank-row {
  display: flex;
  align-items: center;
  min-height: 70rpx;
  gap: 18rpx;
}

.rank-row__num {
  width: 34rpx;
  color: #8a93a3;
  font-size: 26rpx;
  font-weight: 800;
}

.rank-row__num--hot {
  color: #ff5533;
}

.rank-row__name {
  flex: 1;
  min-width: 0;
  color: #252933;
  font-size: 27rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.rank-row__hot {
  color: #9aa2af;
  font-size: 23rpx;
}
</style>
