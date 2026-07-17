<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { tagApi } from '@/api/index';

// tags：标签列表数据。
const tags = ref<Array<Record<string, unknown>>>([]);

// fetch：加载标签列表。
async function fetch() {
  tags.value = (await tagApi.list()) as Array<Record<string, unknown>>;
}

onMounted(() => void fetch());
</script>

<template>
  <view class="hottag">
    <view v-if="tags.length" class="tag-grid">
      <view v-for="tag in tags" :key="String(tag.id)" class="tag-item">
        <text># {{ tag.name }}</text>
      </view>
    </view>
    <view v-else class="hottag__empty">
      <up-empty text="暂无热门标签" mode="list" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.hottag {
  min-height: 100vh;
  padding: 28rpx 24rpx;
  background: #f6f7fb;
}

.tag-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 22rpx;
}

.tag-item {
  min-width: 0;
  height: 72rpx;
  border-radius: 8rpx;
  background: #ffffff;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0 12rpx;
}

.tag-item text {
  color: #252933;
  font-size: 24rpx;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.hottag__empty {
  padding-top: 120rpx;
}
</style>
