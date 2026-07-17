<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import { Modal, message } from 'ant-design-vue';
import { orderApi } from '@/api/order';
import { formatDateTime, formatMoney } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

const router = useRouter();
const filter = reactive({
  orderNo: '',
  userKeyword: '',
  planType: undefined as string | undefined,
  status: undefined as number | undefined,
});
const list = ref<Array<Record<string, unknown>>>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);

async function fetchList() {
  loading.value = true;
  try {
    const res = await orderApi.list({ ...filter, current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as Array<Record<string, unknown>>;
    pagination.total = res.pagination.total;
  } finally { loading.value = false; }
}

function reset() {
  filter.orderNo = ''; filter.userKeyword = ''; filter.planType = undefined; filter.status = undefined;
  pagination.current = 1; fetchList();
}

function refund(id: number) {
  Modal.confirm({
    title: '确认退款？退款后用户 VIP 状态不会自动收回。',
    onOk: async () => {
      await orderApi.refund(id);
      message.success('退款成功');
      fetchList();
    },
  });
}

const planLabels: Record<string, string> = { monthly: '月度', quarterly: '季度', yearly: '年度', permanent: '永久' };

const columns = [
  { title: '订单号', dataIndex: 'order_no' },
  { title: '用户', dataIndex: 'user_nickname', responsive: ['md'] },
  { title: '套餐', dataIndex: 'plan_type', width: 100 },
  { title: '金额', dataIndex: 'amount', width: 100 },
  { title: '状态', dataIndex: 'status', width: 100 },
  { title: '支付方式', dataIndex: 'pay_method', responsive: ['lg'] },
  { title: '支付时间', dataIndex: 'paid_at', responsive: ['lg'] },
  { title: '操作', dataIndex: 'action', width: 160 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="订单管理">
    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="订单号"><a-input v-model:value="filter.orderNo" allow-clear /></a-form-item>
      <a-form-item label="用户"><a-input v-model:value="filter.userKeyword" allow-clear placeholder="昵称或手机号" /></a-form-item>
      <a-form-item label="套餐">
        <a-select v-model:value="filter.planType" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option value="monthly">月度</a-select-option>
          <a-select-option value="quarterly">季度</a-select-option>
          <a-select-option value="yearly">年度</a-select-option>
          <a-select-option value="permanent">永久</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option :value="0">待支付</a-select-option>
          <a-select-option :value="1">已支付</a-select-option>
          <a-select-option :value="2">已退款</a-select-option>
        </a-select>
      </a-form-item>
    </search-form>

    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'plan_type'">{{ planLabels[String(record.plan_type)] || record.plan_type }}</template>
        <template v-else-if="column.dataIndex === 'amount'">{{ formatMoney(record.amount as string) }}</template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag v-if="record.status === 0" color="orange">待支付</a-tag>
          <a-tag v-else-if="record.status === 1" color="green">已支付</a-tag>
          <a-tag v-else color="red">已退款</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'paid_at'">{{ formatDateTime(record.paid_at as string) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4">
            <a-button type="link" size="small" @click="router.push(`/order/detail/${record.id}`)">详情</a-button>
            <a-button v-if="record.status === 1" type="link" size="small" danger @click="refund(Number(record.id))">退款</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-pagination
      class="pager"
      v-model:current="pagination.current"
      v-model:page-size="pagination.pageSize"
      :total="pagination.total"
      show-size-changer
      :show-total="(t: number) => `共 ${t} 条`"
      @change="(p: number, ps: number) => { pagination.current = p; pagination.pageSize = ps; fetchList(); }"
    />
  </page-container>
</template>

<style scoped>.pager { margin-top: 16px; text-align: right; }</style>
