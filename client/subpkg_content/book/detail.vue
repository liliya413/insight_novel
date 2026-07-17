<script setup lang="ts">
import { computed, ref } from 'vue';
import { onLoad } from '@dcloudio/uni-app';
import { bookApi, commentApi, downloadApi } from '@/api/index';
import { useBookshelfStore } from '@/store/bookshelf';
import { useFavoriteStore } from '@/store/favorite';
import { useUserStore } from '@/store/user';
import { checkLogin } from '@/utils/auth';

// favoriteStore：收藏状态仓库，用于维护当前书籍收藏状态。
const favoriteStore = useFavoriteStore();

// userStore：用户状态仓库。
const userStore = useUserStore();
// shelfStore：书架状态仓库。
const shelfStore = useBookshelfStore();
// bookId：当前书籍 ID。
const bookId = ref<number | null>(null);
// detail：书籍详情数据。
const detail = ref<Record<string, unknown> | null>(null);
// chapters：章节目录列表。
const chapters = ref<Array<Record<string, unknown>>>([]);
// comments：书评列表。
const comments = ref<Array<Record<string, unknown>>>([]);
// showCommentPopup：是否显示发表评论弹窗。
const showCommentPopup = ref(false);
// commentContent：用户正在编辑的评论内容。
const commentContent = ref('');
// commentRating：用户给当前书籍选择的评分。
const commentRating = ref(5);
// detailLoading：书籍详情加载状态。
const detailLoading = ref(false);
// chaptersLoading：章节目录加载状态。
const chaptersLoading = ref(false);
// commentsLoading：评论加载状态。
const commentsLoading = ref(false);
// commentSubmitting：发表评论提交状态。
const commentSubmitting = ref(false);
// shelfProgressLoading：当前书籍阅读进度的加载状态。
const shelfProgressLoading = ref(false);
// onShelf：当前书籍是否已加入书架。
const onShelf = computed(() => (bookId.value ? shelfStore.isOnShelf(bookId.value) : false));
// readingRecord：当前书籍在书架/阅读历史中的最近阅读记录。
// isFavorite：当前书籍是否已收藏。
const isFavorite = computed(() => (bookId.value ? favoriteStore.isFavorite(bookId.value) : false));
const readingRecord = computed(() => {
  if (!bookId.value) return null;
  return shelfStore.list.find((item) => Number(item.book_id) === bookId.value) || null;
});
// resumeChapterId：当前书籍可继续阅读的章节 ID，没有阅读历史时为 0。
const resumeChapterId = computed(() => Number(readingRecord.value?.chapter_id || 0));
// readButtonText：底部主阅读按钮文案，有历史时展示继续阅读。
const readButtonText = computed(() => (resumeChapterId.value ? '继续阅读' : '立即阅读'));
// chapterTotal：章节总数，优先使用详情接口返回的实时统计值。
const chapterTotal = computed(() => {
  const total = Number(detail.value?.chapter_count ?? chapters.value.length ?? 0);
  return Number.isFinite(total) ? total : 0;
});
// commentStatusTextMap：评论审核状态文案映射，用于展示本人待审核评论。
const commentStatusTextMap: Record<number, string> = {
  0: '待审核',
  2: '未通过',
};
// previewComments：详情页评论预览列表，完整列表进入全部评论页查看。
const previewComments = computed(() => comments.value.slice(0, 5));

// formatCount：把数字格式化成适合小程序展示的文案。
function formatCount(value: unknown): string {
  const num = Number(value || 0);
  if (!Number.isFinite(num)) return '0';
  if (num >= 10000) return `${(num / 10000).toFixed(1)}万`;
  return String(num);
}

// fetchDetail：加载书籍详情。
async function fetchDetail(id: number): Promise<void> {
  detailLoading.value = true;
  try {
    detail.value = await bookApi.detail(id);
  } finally {
    detailLoading.value = false;
  }
}

// fetchChapters：加载章节目录。
async function fetchChapters(id: number): Promise<void> {
  chaptersLoading.value = true;
  try {
    chapters.value = (await bookApi.chapters(id)) as Array<Record<string, unknown>>;
  } finally {
    chaptersLoading.value = false;
  }
}

// fetchComments：加载书籍评论。
async function fetchComments(id: number): Promise<void> {
  commentsLoading.value = true;
  try {
    const commentResult = await commentApi.list(id);
    comments.value = commentResult.list as Array<Record<string, unknown>>;
  } finally {
    commentsLoading.value = false;
  }
}

// fetchShelfProgress：加载书架/阅读历史进度，未登录时跳过。
async function fetchShelfProgress(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  shelfProgressLoading.value = true;
  try {
    await shelfStore.fetch();
  } catch {
    // 进度加载失败不阻塞书籍详情展示，点击阅读时会回退到第一章。
  } finally {
    shelfProgressLoading.value = false;
  }
}

// fetchAll：并行加载详情、目录、评论和阅读进度，减少进入详情页等待时间。
// fetchFavoriteStatus：登录后加载收藏状态。
async function fetchFavoriteStatus(): Promise<void> {
  if (!userStore.isLoggedIn) return;
  await favoriteStore.fetch();
}

async function fetchAll(id: number): Promise<void> {
  bookId.value = id;
  await Promise.allSettled([fetchDetail(id), fetchChapters(id), fetchComments(id), fetchShelfProgress(), fetchFavoriteStatus()]);
}

// toggleShelf：切换当前书籍的书架状态。
async function toggleShelf(): Promise<void> {
  if (!checkLogin()) return;
  if (!bookId.value) return;
  const nextOnShelf = !onShelf.value;
  if (onShelf.value) await shelfStore.remove(bookId.value);
  else await shelfStore.add(bookId.value);
  uni.showToast({ title: nextOnShelf ? '已加入书架' : '已移出书架', icon: 'success' });
}

// readChapter：跳转阅读器，优先读取指定章节，其次延续上次阅读章节，最后读取第一章。
// toggleFavorite：切换当前书籍收藏状态。
async function toggleFavorite(): Promise<void> {
  if (!checkLogin()) return;
  if (!bookId.value) return;
  const nextFavorite = !isFavorite.value;
  if (isFavorite.value) await favoriteStore.remove(bookId.value);
  else await favoriteStore.add(bookId.value);
  uni.showToast({ title: nextFavorite ? '已收藏' : '已取消收藏', icon: 'success' });
}

// cacheBook：把当前书籍章节加入离线下载任务。
async function cacheBook(): Promise<void> {
  if (!checkLogin()) return;
  if (!bookId.value) return;
  const chapterIds = chapters.value.map((chapter) => Number(chapter.id)).filter(Boolean);
  const result = await downloadApi.add(bookId.value, chapterIds);
  uni.showToast({ title: `已缓存${result.count}章`, icon: 'success' });
}

async function readChapter(chapterId?: number): Promise<void> {
  if (!bookId.value) return;
  if (chaptersLoading.value) {
    uni.showToast({ title: '目录加载中，请稍候', icon: 'none' });
    return;
  }
  if (!chapterId && userStore.isLoggedIn && !resumeChapterId.value) {
    await fetchShelfProgress();
  }
  const currentChapterId = chapterId ?? (resumeChapterId.value || Number(chapters.value[0]?.id));
  if (!currentChapterId) {
    uni.showToast({ title: '暂无章节', icon: 'none' });
    return;
  }
  uni.navigateTo({ url: `/subpkg_content/reader/index?bookId=${bookId.value}&chapterId=${currentChapterId}` });
}

// gotoAuthor：跳转作者主页。
function gotoAuthor(): void {
  if (detail.value?.author_id) {
    uni.navigateTo({ url: `/subpkg_content/author/index?id=${detail.value.author_id}` });
  }
}

// gotoAllComments：跳转全部评论页，查看当前书籍的完整评论列表。
function gotoAllComments(): void {
  if (!bookId.value) return;
  uni.navigateTo({ url: `/subpkg_content/book/comments?bookId=${bookId.value}` });
}

// openCommentPopup：打开发表评论弹窗，未登录时先引导登录。
function openCommentPopup(): void {
  if (!checkLogin()) return;
  commentContent.value = '';
  commentRating.value = 5;
  showCommentPopup.value = true;
}

// submitComment：提交当前书籍评论，成功后刷新书友评论列表。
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
    await fetchComments(bookId.value);
  } finally {
    commentSubmitting.value = false;
  }
}

onLoad((opt) => {
  const id = Number(opt?.id);
  if (id) void fetchAll(id);
});

</script>

<template>
  <view v-if="detail" class="detail">
    <view class="detail__top">
      <up-image v-if="detail.cover_image" :src="String(detail.cover_image)" width="146rpx" height="198rpx" radius="8rpx" mode="aspectFill" />
      <view v-else class="detail__cover">暂无封面</view>
      <view class="detail__main">
        <text class="detail__title">{{ detail.title }}</text>
        <text class="detail__meta" @tap="gotoAuthor">作者 · {{ detail.author_name || detail.author_username || '佚名' }}</text>
        <text class="detail__meta">{{ detail.category_name || '小说' }} · {{ formatCount(detail.word_count) }}字</text>
        <view class="detail__stars">
          <up-rate :model-value="Number(detail.rating || 4.8)" readonly size="15" active-color="#f5a623" />
          <text class="detail__score">{{ detail.rating || '4.8' }}万人评分</text>
        </view>
      </view>
    </view>

    <view class="detail__stats">
      <view class="detail__stat">
        <text class="detail__stat-num">{{ formatCount(detail.view_count) }}</text>
        <text class="detail__stat-label">阅读</text>
      </view>
      <view class="detail__stat">
        <text class="detail__stat-num">{{ chapterTotal }}</text>
        <text class="detail__stat-label">章节</text>
      </view>
      <view class="detail__stat">
        <text class="detail__stat-num">TOP {{ detail.sort_weight || 2 }}</text>
        <text class="detail__stat-label">榜单</text>
      </view>
    </view>

    <view class="detail__section">
      <text class="detail__section-title">简介</text>
      <text class="detail__desc">{{ detail.description || '暂无简介' }}</text>
    </view>

    <view class="detail__section">
      <view class="detail__section-head">
        <text class="detail__section-title">目录</text>
        <text class="detail__muted">共{{ chapterTotal }}章</text>
      </view>
      <view v-if="chaptersLoading" class="detail__chapter-empty">
        <up-loading-icon text="目录加载中" />
      </view>
      <scroll-view v-else-if="chapters.length" scroll-y class="detail__chapter-list">
        <up-cell
          v-for="c in chapters"
          :key="String(c.id)"
          :title="String(c.title || '未命名章节')"
          is-link
          :border="false"
          clickable
          @click="readChapter(Number(c.id))"
        />
      </scroll-view>
      <view v-else class="detail__chapter-empty">暂无章节</view>
    </view>

    <view class="detail__section">
      <view class="detail__section-head">
        <text class="detail__section-title">书友评论</text>
        <view class="detail__comment-actions">
          <button v-if="comments.length > previewComments.length" class="detail__comment-more" @tap="gotoAllComments">全部 {{ comments.length }}</button>
          <button class="detail__comment-btn" @tap="openCommentPopup">写评论</button>
        </view>
      </view>
      <view v-if="commentsLoading" class="detail__comment-empty">
        <up-loading-icon text="评论加载中" />
      </view>
      <view v-else-if="comments.length">
        <view v-for="c in previewComments" :key="String(c.id)" class="detail__comment">
          <up-avatar :src="String(c.user_avatar || '')" :text="c.user_avatar ? '' : String(c.user_nickname || '书').charAt(0)" size="34" />
          <view class="detail__comment-main">
            <view class="detail__comment-user-line">
              <text class="detail__comment-user">{{ c.user_nickname || '书友' }}</text>
              <text v-if="Number(c.status) !== 1" class="detail__comment-status">{{ commentStatusTextMap[Number(c.status)] || '审核中' }}</text>
            </view>
            <text class="detail__comment-text">{{ c.content }}</text>
          </view>
        </view>
        <view v-if="comments.length > previewComments.length" class="detail__comment-view-all" @tap="gotoAllComments">
          <text>查看全部 {{ comments.length }} 条评论</text>
          <up-icon name="arrow-right" size="14" color="#9aa2af" />
        </view>
      </view>
      <view v-else class="detail__comment-empty">
        <view class="detail__comment-empty-icon">
          <up-icon name="chat" size="34" color="#aeb6c3" />
        </view>
        <text class="detail__comment-empty-title">暂无评论</text>
        <text class="detail__comment-empty-desc">读完后可以来写下第一条书评</text>
      </view>
    </view>

    <view class="detail__bar">
      <up-button :text="onShelf ? '已在书架' : '加入书架'" shape="circle" plain @click="toggleShelf" />
      <up-button :text="isFavorite ? '已收藏' : '收藏'" shape="circle" plain @click="toggleFavorite" />
      <up-button text="离线" shape="circle" plain @click="cacheBook" />
      <up-button :text="readButtonText" type="primary" shape="circle" :loading="shelfProgressLoading" @click="readChapter()" />
    </view>

    <up-popup :show="showCommentPopup" mode="bottom" round="12" @close="showCommentPopup = false">
      <view class="detail__comment-popup">
        <view class="detail__comment-popup-head">
          <text class="detail__comment-popup-title">写评论</text>
          <up-icon name="close" size="20" color="#5f6775" @click="showCommentPopup = false" />
        </view>
        <view class="detail__rating-row">
          <text class="detail__rating-label">评分</text>
          <up-rate v-model="commentRating" size="20" active-color="#f5a623" />
        </view>
        <textarea
          v-model="commentContent"
          class="detail__comment-input"
          maxlength="300"
          placeholder="说说你对这本书的看法"
          placeholder-class="detail__comment-placeholder"
        />
        <view class="detail__comment-submit">
          <text class="detail__comment-count">{{ commentContent.length }}/300</text>
          <up-button text="发布" type="primary" color="#111827" shape="circle" :loading="commentSubmitting" custom-style="width: 180rpx;" @click="submitComment" />
        </view>
      </view>
    </up-popup>
  </view>

  <view v-else class="detail__loading">
    <up-loading-icon :text="detailLoading ? '加载中' : '加载中'" />
  </view>
</template>

<style scoped lang="scss">
.detail {
  min-height: 100vh;
  padding: 24rpx 24rpx 150rpx;
  background: #ffffff;
}

.detail__top {
  display: flex;
  gap: 24rpx;
  padding: 26rpx;
  border-radius: 8rpx;
  background: linear-gradient(135deg, #f8fafc, #eef5ff);
}

.detail__cover {
  width: 146rpx;
  height: 198rpx;
  border-radius: 8rpx;
  background: #f1f3f7;
  color: #9aa2af;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 22rpx;
  flex-shrink: 0;
}

.detail__main {
  flex: 1;
  min-width: 0;
}

.detail__title {
  display: block;
  color: #202431;
  font-size: 36rpx;
  font-weight: 800;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.detail__meta {
  display: block;
  margin-top: 10rpx;
  color: #7b8492;
  font-size: 24rpx;
}

.detail__stars {
  display: flex;
  align-items: center;
  gap: 12rpx;
  margin-top: 18rpx;
}

.detail__score {
  color: #8d95a3;
  font-size: 22rpx;
}

.detail__stats {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  margin-top: 24rpx;
  padding: 26rpx 0;
  border-radius: 8rpx;
  background: #f8fafc;
}

.detail__stat {
  text-align: center;
}

.detail__stat-num {
  display: block;
  color: #202431;
  font-size: 30rpx;
  font-weight: 800;
}

.detail__stat-label {
  display: block;
  margin-top: 8rpx;
  color: #8d95a3;
  font-size: 22rpx;
}

.detail__section {
  margin-top: 22rpx;
  padding: 26rpx;
  border-radius: 8rpx;
  background: #ffffff;
  border-bottom: 1rpx solid #f0f1f4;
}

.detail__section-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.detail__section-title {
  display: block;
  color: #202431;
  font-size: 30rpx;
  font-weight: 800;
  margin-bottom: 16rpx;
}

.detail__muted {
  color: #98a0ae;
  font-size: 22rpx;
}

.detail__chapter-list {
  max-height: 560rpx;
  border-radius: 8rpx;
  background: #ffffff;
}

.detail__chapter-empty {
  min-height: 96rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  color: #a0a8b5;
  font-size: 24rpx;
}

.detail__desc {
  color: #555e6e;
  font-size: 26rpx;
  line-height: 1.75;
}

.detail__comment {
  display: flex;
  gap: 18rpx;
  padding: 14rpx 0;
}

.detail__comment-actions {
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.detail__comment-more,
.detail__comment-btn {
  height: 48rpx;
  padding: 0 20rpx;
  border-radius: 24rpx;
  font-size: 22rpx;
  font-weight: 700;
  line-height: 48rpx;
}

.detail__comment-more {
  background: #f2f4f7;
  color: #5f6775;
}

.detail__comment-btn {
  background: #111827;
  color: #fff;
}

.detail__comment-more::after,
.detail__comment-btn::after {
  border: 0;
}

.detail__comment-main {
  flex: 1;
  min-width: 0;
}

.detail__comment-user-line {
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.detail__comment-user,
.detail__comment-text {
  display: block;
}

.detail__comment-user {
  color: #202431;
  font-size: 25rpx;
  font-weight: 700;
}

.detail__comment-status {
  flex-shrink: 0;
  padding: 3rpx 10rpx;
  border-radius: 8rpx;
  background: rgba(214, 155, 69, 0.14);
  color: #d69b45;
  font-size: 20rpx;
  font-weight: 700;
}

.detail__comment-text {
  margin-top: 6rpx;
  color: #697283;
  font-size: 24rpx;
  line-height: 1.55;
}

.detail__comment-view-all {
  margin-top: 14rpx;
  padding: 18rpx 0 4rpx;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8rpx;
  color: #8d95a3;
  font-size: 24rpx;
}

.detail__comment-empty {
  min-height: 180rpx;
  padding: 24rpx 0 12rpx;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.detail__comment-empty-icon {
  width: 72rpx;
  height: 72rpx;
  border-radius: 36rpx;
  background: #f3f5f8;
  display: flex;
  align-items: center;
  justify-content: center;
}

.detail__comment-empty-title,
.detail__comment-empty-desc {
  display: block;
}

.detail__comment-empty-title {
  margin-top: 16rpx;
  color: #4b5563;
  font-size: 26rpx;
  font-weight: 700;
}

.detail__comment-empty-desc {
  margin-top: 8rpx;
  color: #a0a8b5;
  font-size: 23rpx;
}

.detail__comment-popup {
  padding: 30rpx 28rpx calc(36rpx + env(safe-area-inset-bottom));
  background: #fff;
}

.detail__comment-popup-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.detail__comment-popup-title {
  color: #202431;
  font-size: 32rpx;
  font-weight: 900;
}

.detail__rating-row {
  margin-top: 28rpx;
  display: flex;
  align-items: center;
  gap: 18rpx;
}

.detail__rating-label {
  color: #5f6775;
  font-size: 26rpx;
}

.detail__comment-input {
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

.detail__comment-placeholder {
  color: #a0a8b5;
}

.detail__comment-submit {
  margin-top: 20rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.detail__comment-count {
  color: #9aa2af;
  font-size: 22rpx;
}

.detail__bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 10rpx;
  padding: 16rpx 24rpx;
  background: #fff;
  box-shadow: 0 -10rpx 30rpx rgba(20, 28, 40, 0.06);
}

.detail__loading {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #fff;
}
</style>
