<script setup lang="ts">
import { ref, computed } from 'vue';
import { onReachBottom, onShow } from '@dcloudio/uni-app';
import { messageApi } from '@/api/index';
import { useUserStore } from '@/store/user';
import { formatDateTime } from '@/utils/format';

// userStore：用户状态仓库，用于判断消息页是否需要拉取数据。
const userStore = useUserStore();
// list：消息列表数据。
const list = ref<Array<Record<string, unknown>>>([]);
// currentPage：当前已加载到的消息页码。
const currentPage = ref(1);
// pageSize：每次向后加载的消息条数。
const pageSize = 10;
// totalCount：接口返回的当前用户消息总数。
const totalCount = ref(0);
// listLoading：消息列表是否正在请求，避免重复触底请求。
const listLoading = ref(false);
// finished：是否已经加载完全部消息。
const finished = ref(false);
// messageTypes：消息中心顶部分类入口。
const messageTypes = [
  { key: 'system', title: '系统通知', icon: 'bell-fill', color: '#2f7df6', bg: '#edf4ff' },
  { key: 'interaction', title: '互动消息', icon: 'chat-fill', color: '#d99831', bg: '#fff6e7' },
  { key: 'subscription', title: '订阅消息', icon: 'edit-pen-fill', color: '#18a76f', bg: '#edf8f3' },
];
// unreadCount：接口返回的全量未读消息数量。
const unreadCount = ref(0);

// loadedCount：当前已经展示出来的消息数量。
const loadedCount = computed(() => list.value.length);

// fetchUnreadCount：拉取全量未读消息数量。
async function fetchUnreadCount(): Promise<void> {
  const res = await messageApi.unread();
  unreadCount.value = Number(res.count || 0);
}

// fetchList：分页拉取消息列表，reset 为 true 时从第一页重新刷新。
async function fetchList(reset = false): Promise<void> {
  if (!userStore.isLoggedIn) return;
  if (listLoading.value) return;
  if (!reset && finished.value) return;
  if (reset) {
    currentPage.value = 1;
    finished.value = false;
  }
  listLoading.value = true;
  try {
    const [res] = await Promise.all([
      messageApi.list(currentPage.value, pageSize),
      reset ? fetchUnreadCount() : Promise.resolve(),
    ]);
    const nextList = res.list as Array<Record<string, unknown>>;
    const pagination = res.pagination || { total: nextList.length };
    totalCount.value = Number(pagination.total || 0);
    list.value = reset ? nextList : list.value.concat(nextList);
    finished.value = list.value.length >= totalCount.value || nextList.length < pageSize;
    if (!finished.value) currentPage.value += 1;
  } catch {
    if (reset) {
      list.value = [];
      totalCount.value = 0;
    }
    finished.value = true;
  } finally {
    listLoading.value = false;
  }
}

// readAll：将当前消息列表全部标记为已读。
async function readAll() {
  try {
    await messageApi.markAllRead();
    list.value.forEach((message) => ((message as Record<string, unknown>).is_read = 1));
    unreadCount.value = 0;
    uni.showToast({ title: '全部已读', icon: 'success' });
  } catch {
    // ignore：标记失败时保留当前列表状态。
  }
}

// readOne：将指定消息标记为已读。
async function readOne(id: number) {
  try {
    await messageApi.markRead(id);
    const message = list.value.find((item) => Number(item.id) === id);
    if (message && !message.is_read) {
      message.is_read = 1;
      unreadCount.value = Math.max(0, unreadCount.value - 1);
    }
  } catch {
    // ignore：标记失败时保留当前消息状态。
  }
}

// getMessageTag：根据消息类型返回展示标签。
function getMessageTag(type: unknown) {
  if (type === 'system') return '系统';
  if (type === 'interaction') return '互动';
  return '订阅';
}

// getTypeCount：统计指定类型消息数量。
function getTypeCount(type: string) {
  return list.value.filter((item) => String(item.type || 'comment') === type).length;
}

// loadMore：页面触底时继续加载下一页消息。
function loadMore(): void {
  void fetchList(false);
}

onShow(() => void fetchList(true));
onReachBottom(loadMore);
</script>

<template>
  <view class="message">
    <view v-if="!userStore.isLoggedIn" class="message__empty">
      <up-empty text="请先登录" mode="permission" />
    </view>

    <template v-else>
      <view class="message__top">
        <view v-for="item in messageTypes" :key="item.key" class="message-type">
          <view class="message-type__icon" :style="{ background: item.bg }">
            <up-icon :name="item.icon" :color="item.color" size="19" />
          </view>
          <text>{{ item.title }}</text>
          <text>{{ getTypeCount(item.key) }}条</text>
        </view>
      </view>

      <view class="message__header">
        <text>未读 {{ unreadCount }} 条 · 共 {{ totalCount }} 条</text>
        <button class="message__read-btn" @tap="readAll">全部已读</button>
      </view>

      <view v-if="!list.length" class="message__empty">
        <up-empty text="暂无消息" mode="message" />
      </view>

      <view v-else class="message__list">
        <view v-for="item in list" :key="String(item.id)" class="message__item" @tap="readOne(Number(item.id))">
          <view class="message__dot" :class="!item.is_read && 'message__dot--unread'"></view>
          <view class="message__main">
            <view class="message__title-line">
              <text class="message__title">{{ item.title }}</text>
              <text class="message__tag">{{ getMessageTag(item.type) }}</text>
            </view>
            <text class="message__content">{{ item.content }}</text>
            <text class="message__time">{{ formatDateTime(String(item.created_at)) }}</text>
          </view>
        </view>
      </view>

      <view v-if="list.length" class="message__load">
        <text v-if="listLoading">加载中...</text>
        <text v-else-if="finished">已显示全部 {{ loadedCount }} 条消息</text>
        <text v-else>上拉查看更多消息</text>
      </view>
    </template>
    <app-tabbar current="message" />
  </view>
</template>

<style scoped lang="scss">
.message {
  min-height: 100vh;
  padding: 24rpx 24rpx 150rpx;
  background: #f6f7fb;
}

.message__top {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16rpx;
  margin-bottom: 28rpx;
}

.message-type {
  min-width: 0;
  height: 142rpx;
  border-radius: 8rpx;
  background: #ffffff;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 8rpx;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.message-type__icon {
  width: 50rpx;
  height: 50rpx;
  border-radius: 25rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.message-type text:nth-child(2) {
  color: #252933;
  font-size: 24rpx;
  font-weight: 800;
}

.message-type text:nth-child(3) {
  color: #9aa2af;
  font-size: 20rpx;
}

.message__header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 4rpx 18rpx;
}

.message__header text {
  color: #5f6775;
  font-size: 25rpx;
}

.message__read-btn {
  height: 52rpx;
  padding: 0 20rpx;
  border-radius: 26rpx;
  background: #ffffff;
  color: #111827;
  font-size: 23rpx;
  line-height: 52rpx;
}

.message__read-btn::after {
  border: 0;
}

.message__empty {
  padding-top: 120rpx;
}

.message__list {
  background: #ffffff;
  border-radius: 8rpx;
  padding: 0 22rpx;
}

.message__item {
  display: flex;
  gap: 16rpx;
  padding: 22rpx 0;
  border-bottom: 1rpx solid #edf0f5;
}

.message__item:last-child {
  border-bottom: none;
}

.message__dot {
  width: 14rpx;
  height: 14rpx;
  border-radius: 50%;
  margin-top: 12rpx;
  background: #d5dae3;
  flex-shrink: 0;
}

.message__dot--unread {
  background: #ff4d36;
}

.message__main {
  flex: 1;
  min-width: 0;
}

.message__title-line {
  display: flex;
  align-items: center;
  gap: 12rpx;
}

.message__title {
  flex: 1;
  min-width: 0;
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.message__tag {
  padding: 4rpx 12rpx;
  border-radius: 8rpx;
  background: #f2f4f7;
  color: #7a8494;
  font-size: 20rpx;
}

.message__content {
  display: block;
  color: #5f6775;
  font-size: 24rpx;
  line-height: 1.55;
  margin-top: 8rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.message__time {
  display: block;
  color: #9aa2af;
  font-size: 21rpx;
  margin-top: 8rpx;
}

.message__load {
  padding: 24rpx 0 6rpx;
  text-align: center;
  color: #9aa2af;
  font-size: 22rpx;
}
</style>
