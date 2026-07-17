<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { vipPlanApi } from '@/api/order';
import { formatMoney } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

const list = ref<Array<Record<string, unknown>>>([]);
const loading = ref(false);
const editVisible = ref(false);
const editing = reactive<Record<string, unknown>>({
  id: null, name: '', code: 'monthly', duration_days: 30, price: 0, original_price: 0,
  benefits: '', is_active: 1, sort_order: 0,
});

async function fetchList() {
  loading.value = true;
  try { list.value = (await vipPlanApi.list()) as Array<Record<string, unknown>>; }
  finally { loading.value = false; }
}

function openEdit(row?: Record<string, unknown>) {
  if (row) Object.assign(editing, row);
  else Object.assign(editing, { id: null, name: '', code: 'monthly', duration_days: 30, price: 0, original_price: 0, benefits: '', is_active: 1, sort_order: 0 });
  editVisible.value = true;
}

async function onSubmit() {
  if (!editing.name || !editing.code) { message.error('套餐名和编码必填'); return; }
  if (editing.id) await vipPlanApi.update(Number(editing.id), { ...editing });
  else await vipPlanApi.create({ ...editing });
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

async function toggleActive(id: number, current: number) {
  await vipPlanApi.setActive(id, current ? 0 : 1);
  message.success('已更新');
  fetchList();
}

function remove(id: number) {
  Modal.confirm({ title: '确认删除？', onOk: async () => { await vipPlanApi.remove(id); message.success('删除成功'); fetchList(); } });
}

const columns = [
  { title: '套餐名', dataIndex: 'name' },
  { title: '编码', dataIndex: 'code' },
  { title: '时长(天)', dataIndex: 'duration_days', width: 100 },
  { title: '现价', dataIndex: 'price', width: 100 },
  { title: '原价', dataIndex: 'original_price', width: 100 },
  { title: '排序', dataIndex: 'sort_order', width: 80 },
  { title: '上架', dataIndex: 'is_active', width: 80 },
  { title: '操作', dataIndex: 'action', width: 160 },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="VIP 套餐管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增套餐</a-button></template>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'price' || column.dataIndex === 'original_price'">{{ formatMoney(record[column.dataIndex] as string) }}</template>
        <template v-else-if="column.dataIndex === 'is_active'">
          <a-switch :checked="!!record.is_active" @change="toggleActive(Number(record.id), Number(record.is_active))" />
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑套餐' : '新增套餐'" @ok="onSubmit" width="600px">
      <a-form class="admin-modal-form">
        <a-row :gutter="16">
          <a-col :span="12"><a-form-item label="套餐名"><a-input v-model:value="editing.name as string" /></a-form-item></a-col>
          <a-col :span="12"><a-form-item label="编码">
            <a-select v-model:value="editing.code">
              <a-select-option value="monthly">monthly</a-select-option>
              <a-select-option value="quarterly">quarterly</a-select-option>
              <a-select-option value="yearly">yearly</a-select-option>
              <a-select-option value="permanent">permanent</a-select-option>
            </a-select>
          </a-form-item></a-col>
          <a-col :span="8"><a-form-item label="时长(天)"><a-input-number v-model:value="editing.duration_days as number" :min="-1" style="width: 100%" /></a-form-item></a-col>
          <a-col :span="8"><a-form-item label="现价"><a-input-number v-model:value="editing.price as number" :min="0" :step="0.01" style="width: 100%" /></a-form-item></a-col>
          <a-col :span="8"><a-form-item label="原价"><a-input-number v-model:value="editing.original_price as number" :min="0" :step="0.01" style="width: 100%" /></a-form-item></a-col>
          <a-col :span="24"><a-form-item label="权益描述"><a-textarea v-model:value="editing.benefits as string" :rows="3" /></a-form-item></a-col>
          <a-col :span="12"><a-form-item label="上架"><a-switch v-model:checked="editing.is_active" :checked-value="1" :un-checked-value="0" /></a-form-item></a-col>
          <a-col :span="12"><a-form-item label="排序"><a-input-number v-model:value="editing.sort_order as number" style="width: 100%" /></a-form-item></a-col>
        </a-row>
      </a-form>
    </a-modal>
  </page-container>
</template>
