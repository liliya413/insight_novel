<script setup lang="ts">
import { onMounted } from 'vue';
import { storeToRefs } from 'pinia';
import { useFavoriteStore } from '@/store/favorite';
import { useUserStore } from '@/store/user';

// userStore：用户状态仓库，用于判断是否登录。
const userStore = useUserStore();
// favoriteStore：收藏状态仓库，维护当前用户收藏列表。
const favoriteStore = useFavoriteStore();
// list：收藏列表数据。
const { list } = storeToRefs(favoriteStore);

// fetch：加载当前用户收藏列表。
async function fetch(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  await favoriteStore.fetch();
}

// gotoBook：跳转到小说详情页。
function gotoBook(id: number): void {
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// removeFavorite：取消收藏指定小说。
async function removeFavorite(bookId: number): Promise<void> {
  await favoriteStore.remove(bookId);
  uni.showToast({ title: '已取消收藏', icon: 'success' });
}

onMounted(() => void fetch());
</script>

<template>
  <view class="favorite">
    <view v-if="!userStore.isLoggedIn" class="favorite__empty">
      <up-empty text="请先登录" mode="permission" />
    </view>
    <view v-else-if="!list.length" class="favorite__empty">
      <up-empty text="暂无收藏" mode="list" />
    </view>
    <view v-else class="favorite__list">
      <view v-for="item in list" :key="String(item.id)" class="item">
        <view class="item__main" @tap="gotoBook(Number(item.book_id))">
          <up-image v-if="item.cover_image" :src="String(item.cover_image)" width="96rpx" height="128rpx" radius="8rpx" mode="aspectFill" />
          <view v-else class="cover">暂无</view>
          <view class="info">
            <text class="title">{{ item.title }}</text>
            <text class="meta">{{ item.author_name || '佚名' }} · {{ item.category_name || '小说' }}</text>
            <text class="words">{{ item.chapter_count || 0 }}章 · {{ item.status || '连载中' }}</text>
          </view>
        </view>
        <button class="item__remove" @tap.stop="removeFavorite(Number(item.book_id))">取消</button>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.favorite {
  min-height: 100vh;
  padding: 18rpx 24rpx 40rpx;
  background: #f6f7fb;
}

.favorite__empty {
  padding-top: 120rpx;
}

.favorite__list {
  padding: 0 22rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.item {
  display: flex;
  align-items: center;
  gap: 18rpx;
  padding: 18rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.item:last-child {
  border-bottom: 0;
}

.item__main {
  flex: 1;
  min-width: 0;
  display: flex;
  gap: 16rpx;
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
.meta,
.words {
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
  font-size: 23rpx;
  color: #5f6775;
  margin-top: 8rpx;
}

.words {
  font-size: 22rpx;
  color: #9aa2af;
  margin-top: 8rpx;
}

.item__remove {
  flex-shrink: 0;
  padding: 0 18rpx;
  height: 56rpx;
  line-height: 56rpx;
  border-radius: 28rpx;
  background: #f4f6f8;
  color: #5f6775;
  font-size: 23rpx;
}

.item__remove::after {
  border: 0;
}
</style>
