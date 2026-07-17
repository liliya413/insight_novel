<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { tagApi } from '@/api/category';
import PageContainer from '@/components/PageContainer.vue';

const list = ref<Array<Record<string, unknown>>>([]);
const loading = ref(false);
const editVisible = ref(false);
const editing = reactive<{ id: number | null; name: string; color: string; is_hot: 0 | 1; sort_order: number }>({
  id: null, name: '', color: '#1890ff', is_hot: 0, sort_order: 0,
});

async function fetchList() {
  loading.value = true;
  try {
    list.value = (await tagApi.list()) as Array<Record<string, unknown>>;
  } finally { loading.value = false; }
}

function openEdit(row?: Record<string, unknown>) {
  if (row) {
    editing.id = Number(row.id);
    editing.name = String(row.name || '');
    editing.color = String(row.color || '#1890ff');
    editing.is_hot = (row.is_hot ? 1 : 0) as 0 | 1;
    editing.sort_order = Number(row.sort_order || 0);
  } else {
    editing.id = null; editing.name = ''; editing.color = '#1890ff'; editing.is_hot = 0; editing.sort_order = 0;
  }
  editVisible.value = true;
}

async function onSubmit() {
  if (!editing.name) { message.error('请填写标签名'); return; }
  if (editing.id) await tagApi.update(editing.id, { name: editing.name, color: editing.color, is_hot: editing.is_hot, sort_order: editing.sort_order });
  else await tagApi.create({ name: editing.name, color: editing.color, is_hot: editing.is_hot, sort_order: editing.sort_order });
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

async function toggleHot(id: number, current: number) {
  await tagApi.setHot(id, current ? 0 : 1);
  message.success('已更新');
  fetchList();
}

function remove(id: number) {
  Modal.confirm({ title: '确认删除？', onOk: async () => { await tagApi.remove(id); message.success('删除成功'); fetchList(); } });
}

const columns = [
  { title: '标签名', dataIndex: 'name' },
  { title: '颜色', dataIndex: 'color', width: 180 },
  { title: '关联小说', dataIndex: 'book_count', width: 100 },
  { title: '热门', dataIndex: 'is_hot', width: 80 },
  { title: '操作', dataIndex: 'action', width: 160 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="标签管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增标签</a-button></template>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'name'">
          <a-tag :color="String(record.color)">{{ record.name }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'color'">
          <span class="color-cell">
            <span class="color-block" :style="{ background: String(record.color) }"></span>
            <span class="color-text">{{ record.color }}</span>
          </span>
        </template>
        <template v-else-if="column.dataIndex === 'is_hot'">
          <a-switch :checked="!!record.is_hot" @change="toggleHot(Number(record.id), Number(record.is_hot))" />
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑标签' : '新增标签'" @ok="onSubmit">
      <a-form class="admin-modal-form">
        <a-form-item label="标签名"><a-input v-model:value="editing.name" /></a-form-item>
        <a-form-item label="颜色"><a-input v-model:value="editing.color" placeholder="#1890ff" /></a-form-item>
        <a-form-item label="热门"><a-switch v-model:checked="editing.is_hot" :checked-value="1" :un-checked-value="0" /></a-form-item>
        <a-form-item label="排序"><a-input-number v-model:value="editing.sort_order" style="width: 100%" /></a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.color-cell {
  align-items: center;
  display: inline-flex;
  gap: 8px;
  min-width: 120px;
  white-space: nowrap;
}

.color-block {
  border-radius: 4px;
  display: inline-block;
  flex: 0 0 auto;
  height: 16px;
  width: 16px;
}

.color-text {
  color: #303133;
  font-family: Consolas, Monaco, monospace;
  white-space: nowrap;
}
</style>
