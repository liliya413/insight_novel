<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { commentApi } from '@/api/comment';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

const filter = reactive({ bookKeyword: '', status: undefined as 0 | 1 | 2 | undefined });
const stats = ref({ pending: 0, approved: 0, rejected: 0 });
const list = ref<Array<Record<string, unknown>>>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);
const selected = ref<number[]>([]);

async function fetchList() {
  loading.value = true;
  try {
    const res = await commentApi.list({ ...filter, current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as Array<Record<string, unknown>>;
    pagination.total = res.pagination.total;
  } finally { loading.value = false; }
}

async function fetchStats() {
  stats.value = await commentApi.stats();
}

function reset() {
  filter.bookKeyword = ''; filter.status = undefined; pagination.current = 1; fetchList();
}

async function audit(id: number, status: 1 | 2) {
  await commentApi.audit(id, status); message.success('审核成功');
  fetchList(); fetchStats();
}

async function batchAudit(status: 1 | 2) {
  if (!selected.value.length) { message.warning('请先选择评论'); return; }
  await commentApi.batchAudit(selected.value, status);
  message.success('批量审核成功');
  selected.value = [];
  fetchList(); fetchStats();
}

function remove(id: number) {
  Modal.confirm({ title: '确认删除？', onOk: async () => { await commentApi.remove(id); message.success('删除成功'); fetchList(); } });
}

const columns = [
  { title: '内容', dataIndex: 'content' },
  { title: '小说', dataIndex: 'book_title', responsive: ['md'] },
  { title: '用户', dataIndex: 'user_nickname', responsive: ['md'] },
  { title: '评分', dataIndex: 'rating', width: 80, responsive: ['lg'] },
  { title: '时间', dataIndex: 'created_at', responsive: ['md'] },
  { title: '状态', dataIndex: 'status', width: 100 },
  { title: '操作', dataIndex: 'action', width: 200 },
];

onMounted(() => { fetchList(); fetchStats(); });
</script>

<template>
  <page-container title="评论管理">
    <a-row :gutter="16" class="mb-md">
      <a-col :xs="8"><a-statistic title="待审核" :value="stats.pending" /></a-col>
      <a-col :xs="8"><a-statistic title="已通过" :value="stats.approved" /></a-col>
      <a-col :xs="8"><a-statistic title="已拒绝" :value="stats.rejected" /></a-col>
    </a-row>

    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="小说"><a-input v-model:value="filter.bookKeyword" allow-clear /></a-form-item>
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option :value="0">待审核</a-select-option>
          <a-select-option :value="1">已通过</a-select-option>
          <a-select-option :value="2">已拒绝</a-select-option>
        </a-select>
      </a-form-item>
    </search-form>

    <a-space class="mb-md">
      <a-button @click="batchAudit(1)">批量通过</a-button>
      <a-button @click="batchAudit(2)" danger>批量拒绝</a-button>
    </a-space>

    <a-table
      :columns="columns"
      :data-source="list"
      :row-selection="{ selectedRowKeys: selected, onChange: (k: number[]) => (selected = k) }"
      :pagination="false"
      row-key="id"
      :loading="loading"
      :scroll="{ x: 'max-content' }"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'created_at'">{{ formatDateTime(record.created_at as string) }}</template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag v-if="record.status === 0" color="orange">待审</a-tag>
          <a-tag v-else-if="record.status === 1" color="green">通过</a-tag>
          <a-tag v-else color="red">拒绝</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4">
            <a-button v-if="record.status !== 1" type="link" size="small" @click="audit(Number(record.id), 1)">通过</a-button>
            <a-button v-if="record.status !== 2" type="link" size="small" @click="audit(Number(record.id), 2)" danger>拒绝</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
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
