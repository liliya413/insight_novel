<script setup lang="ts">
import { ref } from 'vue';
import { onShow } from '@dcloudio/uni-app';
import { commentApi } from '@/api/index';
import { useUserStore } from '@/store/user';
import { formatDateTime } from '@/utils/format';

// userStore：用户状态仓库，用于判断是否登录。
const userStore = useUserStore();
// comments：当前用户发布过的评论列表。
const comments = ref<Array<Record<string, unknown>>>([]);
// loading：我的评论列表加载状态。
const loading = ref(false);

// statusTextMap：评论审核状态文案映射。
const statusTextMap: Record<number, string> = {
  0: '待审核',
  1: '已通过',
  2: '未通过',
};

// fetchComments：加载当前用户的评论列表。
async function fetchComments(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  loading.value = true;
  try {
    comments.value = (await commentApi.my()) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// gotoBook：跳转到评论所属书籍详情页。
function gotoBook(bookId: unknown): void {
  const id = Number(bookId);
  if (!id) return;
  uni.navigateTo({ url: `/subpkg_content/book/detail?id=${id}` });
}

// removeComment：删除当前用户发布的评论。
function removeComment(commentId: unknown): void {
  const id = Number(commentId);
  if (!id) return;
  uni.showModal({
    title: '删除评论',
    content: '确认删除这条评论吗？',
    success: async (result) => {
      if (!result.confirm) return;
      await commentApi.remove(id);
      comments.value = comments.value.filter((item) => Number(item.id) !== id);
      uni.showToast({ title: '已删除', icon: 'success' });
    },
  });
}

onShow(() => void fetchComments());
</script>

<template>
  <view class="comment">
    <view v-if="!userStore.isLoggedIn" class="comment__empty">
      <up-empty text="请先登录查看我的评论" mode="permission" />
    </view>
    <view v-else-if="loading" class="comment__empty">
      <up-loading-icon text="评论加载中" />
    </view>
    <view v-else-if="!comments.length" class="comment__empty">
      <up-empty text="暂无评论" mode="message" />
    </view>
    <view v-else class="comment__list">
      <view v-for="item in comments" :key="String(item.id)" class="comment__item">
        <view class="comment__book" @tap="gotoBook(item.book_id)">
          <up-image v-if="item.book_cover_image" :src="String(item.book_cover_image)" width="72rpx" height="96rpx" radius="8rpx" mode="aspectFill" />
          <view v-else class="comment__cover">书</view>
          <view class="comment__book-main">
            <text class="comment__book-title">{{ item.book_title || '未知书籍' }}</text>
            <text class="comment__time">{{ formatDateTime(String(item.created_at)) }}</text>
          </view>
          <text class="comment__status">{{ statusTextMap[Number(item.status)] || '未知' }}</text>
        </view>
        <text class="comment__content">{{ item.content }}</text>
        <view class="comment__footer">
          <text class="comment__likes">点赞 {{ item.like_count || 0 }}</text>
          <button class="comment__delete" @tap="removeComment(item.id)">删除</button>
        </view>
      </view>
    </view>
  </view>
</template>

<style scoped lang="scss">
.comment {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.comment__empty {
  padding-top: 120rpx;
}

.comment__list {
  display: flex;
  flex-direction: column;
  gap: 18rpx;
}

.comment__item {
  padding: 24rpx;
  border-radius: 8rpx;
  background: #fff;
}

.comment__book {
  display: flex;
  align-items: center;
  gap: 16rpx;
}

.comment__cover {
  width: 72rpx;
  height: 96rpx;
  border-radius: 8rpx;
  background: #edf0f5;
  color: #9aa2af;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
  flex-shrink: 0;
}

.comment__book-main {
  flex: 1;
  min-width: 0;
}

.comment__book-title,
.comment__time {
  display: block;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.comment__book-title {
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
}

.comment__time {
  margin-top: 8rpx;
  color: #9aa2af;
  font-size: 22rpx;
}

.comment__status {
  flex-shrink: 0;
  color: #d69b45;
  font-size: 22rpx;
  font-weight: 700;
}

.comment__content {
  display: block;
  margin-top: 18rpx;
  color: #4b5563;
  font-size: 26rpx;
  line-height: 1.65;
}

.comment__footer {
  margin-top: 18rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.comment__likes {
  color: #9aa2af;
  font-size: 22rpx;
}

.comment__delete {
  height: 48rpx;
  padding: 0 22rpx;
  border-radius: 24rpx;
  background: #f6f7fb;
  color: #5f6775;
  font-size: 22rpx;
  line-height: 48rpx;
}

.comment__delete::after {
  border: 0;
}
</style>
