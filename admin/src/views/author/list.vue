<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { authorApi } from '@/api/user';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

const filter = reactive({ keyword: '' });
const list = ref<Array<Record<string, unknown>>>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);

async function fetchList() {
  loading.value = true;
  try {
    const res = await authorApi.list({ keyword: filter.keyword || undefined, current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as Array<Record<string, unknown>>;
    pagination.total = res.pagination.total;
  } finally { loading.value = false; }
}

function reset() { filter.keyword = ''; pagination.current = 1; fetchList(); }

function demote(id: number) {
  Modal.confirm({ title: '确认降级为读者？', onOk: async () => { await authorApi.demote(id); message.success('已降级'); fetchList(); } });
}

const columns = [
  { title: '头像', dataIndex: 'avatar', width: 70 },
  { title: '笔名', dataIndex: 'nickname' },
  { title: '手机号', dataIndex: 'phone', responsive: ['md'] },
  { title: '签名', dataIndex: 'signature', responsive: ['lg'] },
  { title: '注册时间', dataIndex: 'created_at', responsive: ['md'] },
  { title: '操作', dataIndex: 'action', width: 160 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="作者管理">
    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="作者名"><a-input v-model:value="filter.keyword" placeholder="请输入" allow-clear /></a-form-item>
    </search-form>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'avatar'">
          <a-avatar :src="record.avatar || undefined">{{ String(record.nickname || 'A').charAt(0) }}</a-avatar>
        </template>
        <template v-else-if="column.dataIndex === 'created_at'">{{ formatDateTime(String(record.created_at)) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-button type="link" size="small" danger @click="demote(Number(record.id))">降级为读者</a-button>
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
