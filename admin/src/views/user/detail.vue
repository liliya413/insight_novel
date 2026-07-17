<script setup lang="ts">
import { onMounted, ref } from 'vue';
import { useRoute } from 'vue-router';
import { userApi } from '@/api/user';
import { formatDateTime, formatMoney, maskPhone } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

const route = useRoute();
const id = Number(route.params.id);
const detail = ref<Record<string, unknown> | null>(null);
const orders = ref<Array<Record<string, unknown>>>([]);
const history = ref<Array<Record<string, unknown>>>([]);
const comments = ref<Array<Record<string, unknown>>>([]);
const activeTab = ref('orders');

async function fetchAll() {
  const [d, o, h, c] = await Promise.all([
    userApi.detail(id),
    userApi.orders(id),
    userApi.history(id),
    userApi.comments(id),
  ]);
  detail.value = d as Record<string, unknown>;
  orders.value = o as Array<Record<string, unknown>>;
  history.value = h as Array<Record<string, unknown>>;
  comments.value = c as Array<Record<string, unknown>>;
}

const orderColumns = [
  { title: '订单号', dataIndex: 'order_no' },
  { title: '套餐', dataIndex: 'plan_type' },
  { title: '金额', dataIndex: 'amount' },
  { title: '状态', dataIndex: 'status' },
  { title: '时间', dataIndex: 'created_at' },
];

const historyColumns = [
  { title: '小说', dataIndex: 'title' },
  { title: '章节', dataIndex: 'chapter_title' },
  { title: '时间', dataIndex: 'created_at' },
];

const commentColumns = [
  { title: '小说', dataIndex: 'book_title' },
  { title: '内容', dataIndex: 'content' },
  { title: '状态', dataIndex: 'status' },
  { title: '时间', dataIndex: 'created_at' },
];

onMounted(fetchAll);
</script>

<template>
  <page-container title="用户详情">
    <a-descriptions v-if="detail" :column="2" bordered>
      <a-descriptions-item label="ID">{{ detail.id }}</a-descriptions-item>
      <a-descriptions-item label="昵称">{{ detail.nickname || '-' }}</a-descriptions-item>
      <a-descriptions-item label="手机号">{{ maskPhone(detail.phone as string) }}</a-descriptions-item>
      <a-descriptions-item label="角色">{{ detail.role }}</a-descriptions-item>
      <a-descriptions-item label="累计消费">{{ formatMoney(detail.total_consumption as string) }} 元</a-descriptions-item>
      <a-descriptions-item label="VIP 状态">
        <a-tag v-if="detail.vip_expire_time && new Date(String(detail.vip_expire_time)).getTime() > Date.now()" color="gold">至 {{ formatDateTime(String(detail.vip_expire_time)) }}</a-tag>
        <span v-else class="text-secondary">-</span>
      </a-descriptions-item>
      <a-descriptions-item label="注册时间">{{ formatDateTime(String(detail.created_at)) }}</a-descriptions-item>
      <a-descriptions-item label="最后登录">{{ formatDateTime(String(detail.last_login_at)) }}</a-descriptions-item>
    </a-descriptions>

    <a-tabs v-model:activeKey="activeTab" class="mt-md">
      <a-tab-pane key="orders" tab="订单记录">
        <a-table :columns="orderColumns" :data-source="orders" row-key="id" :pagination="false" />
      </a-tab-pane>
      <a-tab-pane key="history" tab="阅读历史">
        <a-table :columns="historyColumns" :data-source="history" row-key="id" :pagination="false" />
      </a-tab-pane>
      <a-tab-pane key="comments" tab="评论记录">
        <a-table :columns="commentColumns" :data-source="comments" row-key="id" :pagination="false" />
      </a-tab-pane>
    </a-tabs>
  </page-container>
</template>

<style scoped>
.mt-md { margin-top: 16px; }
</style>
