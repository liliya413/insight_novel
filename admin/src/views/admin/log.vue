<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { logApi } from '@/api/banner';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

const tab = ref<'operation' | 'login'>('operation');
const opList = ref<Array<Record<string, unknown>>>([]);
const loginList = ref<Array<Record<string, unknown>>>([]);
const opPage = reactive({ current: 1, pageSize: 20, total: 0 });
const loginPage = reactive({ current: 1, pageSize: 20, total: 0 });
const loading = ref(false);

async function fetchOp() {
  loading.value = true;
  try {
    const res = await logApi.operation({ current: opPage.current, pageSize: opPage.pageSize });
    opList.value = res.list as Array<Record<string, unknown>>;
    opPage.total = res.pagination.total;
  } finally { loading.value = false; }
}

async function fetchLogin() {
  loading.value = true;
  try {
    const res = await logApi.login({ current: loginPage.current, pageSize: loginPage.pageSize });
    loginList.value = res.list as Array<Record<string, unknown>>;
    loginPage.total = res.pagination.total;
  } finally { loading.value = false; }
}

const opColumns = [
  { title: '操作人', dataIndex: 'admin_username' },
  { title: '类型', dataIndex: 'action', width: 100 },
  { title: '模块', dataIndex: 'module', width: 120 },
  { title: '描述', dataIndex: 'description' },
  { title: 'IP', dataIndex: 'ip', responsive: ['md'] },
  { title: '时间', dataIndex: 'created_at' },
];

const loginColumns = [
  { title: '账号', dataIndex: 'username' },
  { title: 'IP', dataIndex: 'ip' },
  { title: '状态', dataIndex: 'status' },
  { title: '失败原因', dataIndex: 'fail_reason', responsive: ['md'] },
  { title: '时间', dataIndex: 'created_at' },
];

onMounted(fetchOp);
</script>

<template>
  <page-container title="操作日志">
    <a-tabs v-model:activeKey="tab" @change="(k: any) => { if (k === 'login') fetchLogin(); else fetchOp(); }">
      <a-tab-pane key="operation" tab="操作日志">
        <a-table :columns="opColumns" :data-source="opList" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
          <template #bodyCell="{ column, record }">
            <template v-if="column.dataIndex === 'created_at'">{{ formatDateTime(record.created_at as string) }}</template>
          </template>
        </a-table>
        <a-pagination
          class="pager"
          v-model:current="opPage.current"
          v-model:page-size="opPage.pageSize"
          :total="opPage.total"
          show-size-changer
          @change="(p: number, ps: number) => { opPage.current = p; opPage.pageSize = ps; fetchOp(); }"
        />
      </a-tab-pane>
      <a-tab-pane key="login" tab="登录日志">
        <a-table :columns="loginColumns" :data-source="loginList" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
          <template #bodyCell="{ column, record }">
            <template v-if="column.dataIndex === 'status'">
              <a-tag :color="record.status ? 'green' : 'red'">{{ record.status ? '成功' : '失败' }}</a-tag>
            </template>
            <template v-else-if="column.dataIndex === 'created_at'">{{ formatDateTime(record.created_at as string) }}</template>
          </template>
        </a-table>
        <a-pagination
          class="pager"
          v-model:current="loginPage.current"
          v-model:page-size="loginPage.pageSize"
          :total="loginPage.total"
          show-size-changer
          @change="(p: number, ps: number) => { loginPage.current = p; loginPage.pageSize = ps; fetchLogin(); }"
        />
      </a-tab-pane>
    </a-tabs>
  </page-container>
</template>

<style scoped>.pager { margin-top: 16px; text-align: right; }</style>
