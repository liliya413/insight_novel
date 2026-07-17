<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { adminApi } from '@/api/banner';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

const list = ref<Array<Record<string, unknown>>>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);

const editVisible = ref(false);
const editing = reactive<Record<string, unknown>>({ id: null, username: '', password: '', nickname: '', role: 'normal' });

async function fetchList() {
  loading.value = true;
  try {
    const res = await adminApi.list({ current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as Array<Record<string, unknown>>;
    pagination.total = res.pagination.total;
  } finally { loading.value = false; }
}

function openEdit(row?: Record<string, unknown>) {
  if (row) {
    Object.assign(editing, { id: row.id, username: row.username, password: '', nickname: row.nickname, role: row.role });
  } else {
    Object.assign(editing, { id: null, username: '', password: '', nickname: '', role: 'normal' });
  }
  editVisible.value = true;
}

async function onSubmit() {
  if (!editing.username) { message.error('用户名必填'); return; }
  if (!editing.id && !editing.password) { message.error('密码必填'); return; }
  if (editing.id) await adminApi.update(Number(editing.id), { nickname: editing.nickname });
  else await adminApi.create({ username: editing.username, password: editing.password, nickname: editing.nickname, role: editing.role });
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

async function toggleStatus(id: number, status: number) {
  await adminApi.setStatus(id, status ? 0 : 1);
  message.success('已更新');
  fetchList();
}

function resetPassword(id: number) {
  Modal.confirm({ title: '确认重置密码为 123456？', onOk: async () => { await adminApi.resetPassword(id); message.success('密码已重置'); } });
}

function remove(id: number) {
  Modal.confirm({ title: '确认删除该管理员？', onOk: async () => { await adminApi.remove(id); message.success('删除成功'); fetchList(); } });
}

const columns = [
  { title: '用户名', dataIndex: 'username' },
  { title: '昵称', dataIndex: 'nickname' },
  { title: '角色', dataIndex: 'role', width: 100 },
  { title: '状态', dataIndex: 'status', width: 80 },
  { title: '最后登录', dataIndex: 'last_login_at', responsive: ['md'] },
  { title: '操作', dataIndex: 'action', width: 240 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="管理员管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增管理员</a-button></template>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'role'">
          <a-tag :color="record.role === 'super' ? 'red' : 'blue'">{{ record.role === 'super' ? '超级管理员' : '普通管理员' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag :color="record.status ? 'green' : 'red'">{{ record.status ? '正常' : '禁用' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'last_login_at'">{{ formatDateTime(record.last_login_at as string) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4" wrap>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button v-if="record.username !== 'admin'" type="link" size="small" @click="toggleStatus(Number(record.id), Number(record.status))">{{ record.status ? '禁用' : '启用' }}</a-button>
            <a-button type="link" size="small" @click="resetPassword(Number(record.id))">重置密码</a-button>
            <a-button v-if="record.username !== 'admin'" type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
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

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑管理员' : '新增管理员'" @ok="onSubmit">
      <a-form class="admin-modal-form">
        <a-form-item label="用户名"><a-input v-model:value="editing.username as string" :disabled="!!editing.id" /></a-form-item>
        <a-form-item v-if="!editing.id" label="密码"><a-input-password v-model:value="editing.password as string" /></a-form-item>
        <a-form-item label="昵称"><a-input v-model:value="editing.nickname as string" /></a-form-item>
        <a-form-item v-if="!editing.id" label="角色">
          <a-select v-model:value="editing.role">
            <a-select-option value="normal">普通管理员</a-select-option>
            <a-select-option value="super">超级管理员</a-select-option>
          </a-select>
        </a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>.pager { margin-top: 16px; text-align: right; }</style>
