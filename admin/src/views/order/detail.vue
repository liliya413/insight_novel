<script setup lang="ts">
import { onMounted, ref } from 'vue';
import { useRoute } from 'vue-router';
import { Modal, message } from 'ant-design-vue';
import { orderApi } from '@/api/order';
import { formatDateTime, formatMoney } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

const route = useRoute();
const id = Number(route.params.id);
const detail = ref<Record<string, unknown> | null>(null);

async function fetchDetail() {
  detail.value = (await orderApi.detail(id)) as Record<string, unknown>;
}

function refund() {
  Modal.confirm({
    title: '确认退款？',
    onOk: async () => { await orderApi.refund(id); message.success('退款成功'); fetchDetail(); },
  });
}

onMounted(fetchDetail);
</script>

<template>
  <page-container title="订单详情">
    <template v-if="detail">
      <a-descriptions :column="2" bordered>
        <a-descriptions-item label="订单号">{{ detail.order_no }}</a-descriptions-item>
        <a-descriptions-item label="状态">
          <a-tag v-if="detail.status === 0" color="orange">待支付</a-tag>
          <a-tag v-else-if="detail.status === 1" color="green">已支付</a-tag>
          <a-tag v-else color="red">已退款</a-tag>
        </a-descriptions-item>
        <a-descriptions-item label="套餐">{{ detail.plan_type }}</a-descriptions-item>
        <a-descriptions-item label="金额">{{ formatMoney(detail.amount as string) }} 元</a-descriptions-item>
        <a-descriptions-item label="支付方式">{{ detail.pay_method || '-' }}</a-descriptions-item>
        <a-descriptions-item label="第三方流水号">{{ detail.transaction_no || '-' }}</a-descriptions-item>
        <a-descriptions-item label="支付时间">{{ formatDateTime(detail.paid_at as string) }}</a-descriptions-item>
        <a-descriptions-item label="VIP 过期">{{ formatDateTime(detail.expire_at as string) }}</a-descriptions-item>
        <a-descriptions-item label="退款时间">{{ formatDateTime(detail.refund_at as string) }}</a-descriptions-item>
        <a-descriptions-item label="退款管理员">{{ detail.refund_admin_id || '-' }}</a-descriptions-item>
      </a-descriptions>

      <a-divider>用户信息</a-divider>
      <a-descriptions v-if="detail.user" :column="2" bordered>
        <a-descriptions-item label="ID">{{ (detail.user as Record<string, unknown>).id }}</a-descriptions-item>
        <a-descriptions-item label="昵称">{{ (detail.user as Record<string, unknown>).nickname }}</a-descriptions-item>
        <a-descriptions-item label="手机号">{{ (detail.user as Record<string, unknown>).phone || '-' }}</a-descriptions-item>
      </a-descriptions>

      <div class="action-bar">
        <a-button v-if="detail.status === 1" danger @click="refund">退款</a-button>
      </div>
    </template>
  </page-container>
</template>

<style scoped>.action-bar { margin-top: 24px; text-align: right; }</style>
