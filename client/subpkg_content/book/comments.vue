<script setup lang="ts">
import { ref } from 'vue';
import { onLoad } from '@dcloudio/uni-app';
import { commentApi } from '@/api/index';
import { checkLogin } from '@/utils/auth';
import { formatDateTime } from '@/utils/format';

// bookId：当前评论列表所属的书籍 ID。
const bookId = ref<number | null>(null);
// comments：当前书籍的完整评论列表。
const comments = ref<Array<Record<string, unknown>>>([]);
// loading：评论列表加载状态。
const loading = ref(false);
// showCommentPopup：是否显示发表评论弹窗。
const showCommentPopup = ref(false);
// commentContent：用户正在编辑的评论内容。
const commentContent = ref('');
// commentRating：用户给当前书籍选择的评分。
const commentRating = ref(5);
// commentSubmitting：发表评论提交状态。
const commentSubmitting = ref(false);

// commentStatusTextMap：评论审核状态文案映射，用于展示本人待审核评论。
const commentStatusTextMap: Record<number, string> = {
  0: '待审核',
  2: '未通过',
};

// fetchComments：加载当前书籍全部评论。
async function fetchComments(): Promise<void> {
  if (!bookId.value) return;
  loading.value = true;
  try {
    const result = await commentApi.list(bookId.value, 1, 100);
    comments.value = result.list as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// openCommentPopup：打开发表评论弹窗，未登录时先引导登录。
function openCommentPopup(): void {
  if (!checkLogin()) return;
  commentContent.value = '';
  commentRating.value = 5;
  showCommentPopup.value = true;
}

// submitComment：提交当前书籍评论，成功后刷新全部评论列表。
async function submitComment(): Promise<void> {
  if (!bookId.value) return;
  const content = commentContent.value.trim();
  if (!content) {
    uni.showToast({ title: '请输入评论内容', icon: 'none' });
    return;
  }
  commentSubmitting.value = true;
  try {
    const result = await commentApi.create({
      book_id: bookId.value,
      content,
      rating: commentRating.value,
    });
    showCommentPopup.value = false;
    commentContent.value = '';
    uni.showToast({
      title: Number(result.status) === 1 ? '评论成功' : '已提交审核',
      icon: 'success',
    });
    await fetchComments();
  } finally {
    commentSubmitting.value = false;
  }
}

onLoad((options) => {
  const id = Number(options?.bookId);
  if (!id) {
    uni.showToast({ title: '书籍不存在', icon: 'none' });
    return;
  }
  bookId.value = id;
  void fetchComments();
});
</script>

<template>
  <view class="comments">
    <view class="comments__header">
      <text class="comments__title">全部评论</text>
      <button class="comments__write" @tap="openCommentPopup">写评论</button>
    </view>

    <view v-if="loading" class="comments__empty">
      <up-loading-icon text="评论加载中" />
    </view>
    <view v-else-if="!comments.length" class="comments__empty">
      <up-empty text="暂无评论" mode="message" />
    </view>
    <view v-else class="comments__list">
      <view v-for="item in comments" :key="String(item.id)" class="comments__item">
        <up-avatar :src="String(item.user_avatar || '')" :text="item.user_avatar ? '' : String(item.user_nickname || '书').charAt(0)" size="38" />
        <view class="comments__main">
          <view class="comments__user-line">
            <text class="comments__user">{{ item.user_nickname || '书友' }}</text>
            <text v-if="Number(item.status) !== 1" class="comments__status">{{ commentStatusTextMap[Number(item.status)] || '审核中' }}</text>
          </view>
          <text class="comments__content">{{ item.content }}</text>
          <view class="comments__meta">
            <text>{{ formatDateTime(String(item.created_at)) }}</text>
            <text>点赞 {{ item.like_count || 0 }}</text>
          </view>
        </view>
      </view>
    </view>

    <up-popup :show="showCommentPopup" mode="bottom" round="12" @close="showCommentPopup = false">
      <view class="comments__popup">
        <view class="comments__popup-head">
          <text class="comments__popup-title">写评论</text>
          <up-icon name="close" size="20" color="#5f6775" @click="showCommentPopup = false" />
        </view>
        <view class="comments__rating-row">
          <text class="comments__rating-label">评分</text>
          <up-rate v-model="commentRating" size="20" active-color="#f5a623" />
        </view>
        <textarea
          v-model="commentContent"
          class="comments__input"
          maxlength="300"
          placeholder="说说你对这本书的看法"
          placeholder-class="comments__placeholder"
        />
        <view class="comments__submit">
          <text class="comments__count">{{ commentContent.length }}/300</text>
          <up-button text="发布" type="primary" color="#111827" shape="circle" :loading="commentSubmitting" custom-style="width: 180rpx;" @click="submitComment" />
        </view>
      </view>
    </up-popup>
  </view>
</template>

<style scoped lang="scss">
.comments {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.comments__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 20rpx;
}

.comments__title {
  color: #202431;
  font-size: 34rpx;
  font-weight: 900;
}

.comments__write {
  height: 52rpx;
  padding: 0 22rpx;
  border-radius: 26rpx;
  background: #111827;
  color: #fff;
  font-size: 23rpx;
  font-weight: 700;
  line-height: 52rpx;
}

.comments__write::after {
  border: 0;
}

.comments__empty {
  padding-top: 120rpx;
}

.comments__list {
  border-radius: 8rpx;
  background: #fff;
  padding: 0 24rpx;
}

.comments__item {
  display: flex;
  gap: 18rpx;
  padding: 24rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.comments__item:last-child {
  border-bottom: 0;
}

.comments__main {
  flex: 1;
  min-width: 0;
}

.comments__user-line {
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.comments__user {
  color: #202431;
  font-size: 26rpx;
  font-weight: 800;
}

.comments__status {
  padding: 3rpx 10rpx;
  border-radius: 8rpx;
  background: rgba(214, 155, 69, 0.14);
  color: #d69b45;
  font-size: 20rpx;
  font-weight: 700;
}

.comments__content {
  display: block;
  margin-top: 8rpx;
  color: #4b5563;
  font-size: 25rpx;
  line-height: 1.65;
}

.comments__meta {
  margin-top: 10rpx;
  display: flex;
  align-items: center;
  gap: 20rpx;
  color: #9aa2af;
  font-size: 21rpx;
}

.comments__popup {
  padding: 30rpx 28rpx calc(36rpx + env(safe-area-inset-bottom));
  background: #fff;
}

.comments__popup-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.comments__popup-title {
  color: #202431;
  font-size: 32rpx;
  font-weight: 900;
}

.comments__rating-row {
  margin-top: 28rpx;
  display: flex;
  align-items: center;
  gap: 18rpx;
}

.comments__rating-label {
  color: #5f6775;
  font-size: 26rpx;
}

.comments__input {
  width: 100%;
  min-height: 220rpx;
  margin-top: 24rpx;
  padding: 20rpx;
  box-sizing: border-box;
  border-radius: 8rpx;
  background: #f6f7fb;
  color: #252933;
  font-size: 26rpx;
  line-height: 1.6;
}

.comments__placeholder {
  color: #a0a8b5;
}

.comments__submit {
  margin-top: 20rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.comments__count {
  color: #9aa2af;
  font-size: 22rpx;
}
</style>
