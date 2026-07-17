<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { categoryApi } from '@/api/category';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';

const list = ref<Array<Record<string, unknown>>>([]);
const loading = ref(false);
const editVisible = ref(false);
const editing = reactive<{ id: number | null; name: string; icon: string; sort_order: number }>({
  id: null, name: '', icon: '', sort_order: 0,
});

async function fetchList() {
  loading.value = true;
  try {
    list.value = (await categoryApi.list()) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

function openEdit(row?: Record<string, unknown>) {
  if (row) {
    editing.id = Number(row.id);
    editing.name = String(row.name || '');
    editing.icon = String(row.icon || '');
    editing.sort_order = Number(row.sort_order || 0);
  } else {
    editing.id = null;
    editing.name = '';
    editing.icon = '';
    editing.sort_order = 0;
  }
  editVisible.value = true;
}

async function onSubmit() {
  if (!editing.name) {
    message.error('请填写分类名');
    return;
  }
  if (editing.id) await categoryApi.update(editing.id, { name: editing.name, icon: editing.icon, sort_order: editing.sort_order });
  else await categoryApi.create({ name: editing.name, icon: editing.icon, sort_order: editing.sort_order });
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

function remove(id: number) {
  Modal.confirm({
    title: '确认删除？',
    onOk: async () => {
      await categoryApi.remove(id);
      message.success('删除成功');
      fetchList();
    },
  });
}

const columns = [
  { title: '排序', dataIndex: 'sort_order', width: 80 },
  { title: '图标', dataIndex: 'icon', width: 140 },
  { title: '分类名', dataIndex: 'name' },
  { title: '关联小说', dataIndex: 'book_count', width: 100 },
  { title: '创建时间', dataIndex: 'created_at', responsive: ['md'] },
  { title: '操作', dataIndex: 'action', width: 160 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="分类管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增分类</a-button></template>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'icon'">
          <a-image v-if="record.icon" :src="String(record.icon)" :width="48" :height="48" class="icon" />
          <span v-else class="text-secondary">-</span>
        </template>
        <template v-else-if="column.dataIndex === 'created_at'">{{ formatDateTime(String(record.created_at)) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑分类' : '新增分类'" @ok="onSubmit">
      <a-form class="admin-modal-form">
        <a-form-item label="分类名"><a-input v-model:value="editing.name" /></a-form-item>
        <a-form-item label="图标"><image-upload v-model="editing.icon" scene="icons" preview /></a-form-item>
        <a-form-item label="排序"><a-input-number v-model:value="editing.sort_order" style="width: 100%" /></a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.icon :deep(img) {
  object-fit: contain;
}

.icon {
  display: block;
}
</style>
