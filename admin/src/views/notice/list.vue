<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { noticeApi } from '@/api/comment';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import RichEditor from '@/components/RichEditor.vue';

const filter = reactive({ status: undefined as string | undefined });
const list = ref<Array<Record<string, unknown>>>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);

const editVisible = ref(false);
const editing = reactive<Record<string, unknown>>({
  id: null, title: '', content: '', type: 'system', target: 'all',
});

async function fetchList() {
  loading.value = true;
  try {
    const res = await noticeApi.list({ ...filter, current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as Array<Record<string, unknown>>;
    pagination.total = res.pagination.total;
  } finally { loading.value = false; }
}

function reset() { filter.status = undefined; pagination.current = 1; fetchList(); }

function openEdit(row?: Record<string, unknown>) {
  if (row) Object.assign(editing, row);
  else Object.assign(editing, { id: null, title: '', content: '', type: 'system', target: 'all' });
  editVisible.value = true;
}

async function onSubmit() {
  if (!editing.title) { message.error('标题必填'); return; }
  if (editing.id) await noticeApi.update(Number(editing.id), { title: editing.title, content: editing.content, type: editing.type, target: editing.target });
  else await noticeApi.create({ title: editing.title, content: editing.content, type: editing.type, target: editing.target });
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

async function publish(id: number) {
  Modal.confirm({
    title: '确认发布？发布后将向目标用户推送消息。',
    onOk: async () => {
      const r = await noticeApi.publish(id);
      message.success(`发布成功，已推送 ${r.pushedCount} 条消息`);
      fetchList();
    },
  });
}

async function recall(id: number) {
  Modal.confirm({
    title: '确认撤回？将删除已推送的消息。',
    onOk: async () => { await noticeApi.recall(id); message.success('已撤回'); fetchList(); },
  });
}

function remove(id: number) {
  Modal.confirm({ title: '确认删除？', onOk: async () => { await noticeApi.remove(id); message.success('删除成功'); fetchList(); } });
}

const typeLabels: Record<string, string> = { system: '系统', activity: '活动', update: '更新' };
const targetLabels: Record<string, string> = { all: '全部', vip: 'VIP', reader: '读者', author: '作者' };
const statusLabels: Record<string, string> = { draft: '草稿', published: '已发布', recalled: '已撤回' };

const columns = [
  { title: '标题', dataIndex: 'title' },
  { title: '类型', dataIndex: 'type', width: 100 },
  { title: '范围', dataIndex: 'target', width: 100 },
  { title: '状态', dataIndex: 'status', width: 100 },
  { title: '发布时间', dataIndex: 'publish_at', responsive: ['md'] },
  { title: '操作', dataIndex: 'action', width: 240 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="公告管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增公告</a-button></template>

    <a-form layout="inline" class="mb-md" @submit.prevent="(pagination.current = 1, fetchList())">
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option value="draft">草稿</a-select-option>
          <a-select-option value="published">已发布</a-select-option>
          <a-select-option value="recalled">已撤回</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item>
        <a-button type="primary" html-type="submit">搜索</a-button>
        <a-button class="ml-sm" @click="reset">重置</a-button>
      </a-form-item>
    </a-form>

    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'type'">{{ typeLabels[String(record.type)] }}</template>
        <template v-else-if="column.dataIndex === 'target'">{{ targetLabels[String(record.target)] }}</template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag v-if="record.status === 'published'" color="green">已发布</a-tag>
          <a-tag v-else-if="record.status === 'draft'">草稿</a-tag>
          <a-tag v-else color="red">已撤回</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'publish_at'">{{ formatDateTime(record.publish_at as string) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4" wrap>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button v-if="record.status !== 'published'" type="link" size="small" @click="publish(Number(record.id))">发布</a-button>
            <a-button v-if="record.status === 'published'" type="link" size="small" @click="recall(Number(record.id))">撤回</a-button>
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

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑公告' : '新增公告'" @ok="onSubmit" width="720px">
      <a-form class="admin-modal-form">
        <a-form-item label="标题"><a-input v-model:value="editing.title as string" /></a-form-item>
        <a-row :gutter="16">
          <a-col :span="12"><a-form-item label="类型">
            <a-select v-model:value="editing.type">
              <a-select-option value="system">系统</a-select-option>
              <a-select-option value="activity">活动</a-select-option>
              <a-select-option value="update">更新</a-select-option>
            </a-select>
          </a-form-item></a-col>
          <a-col :span="12"><a-form-item label="推送范围">
            <a-select v-model:value="editing.target">
              <a-select-option value="all">全部</a-select-option>
              <a-select-option value="vip">VIP</a-select-option>
              <a-select-option value="reader">读者</a-select-option>
              <a-select-option value="author">作者</a-select-option>
            </a-select>
          </a-form-item></a-col>
        </a-row>
        <a-form-item label="内容"><rich-editor v-model="editing.content as string" /></a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.pager { margin-top: 16px; text-align: right; }
.ml-sm { margin-left: 8px; }
</style>
