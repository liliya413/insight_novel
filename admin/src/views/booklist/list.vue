<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { bookApi } from '@/api/book';
import { booklistApi } from '@/api/booklist';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';

interface BookOption {
  id: number;
  title: string;
}

// list：后台书单表格数据。
const list = ref<Array<Record<string, unknown>>>([]);
// bookOptions：可加入书单的小说选择项。
const bookOptions = ref<BookOption[]>([]);
// loading：列表加载状态。
const loading = ref(false);
// editVisible：书单编辑弹窗是否显示。
const editVisible = ref(false);
// editing：当前正在编辑的书单表单。
const editing = reactive<Record<string, unknown>>({
  id: null,
  title: '',
  description: '',
  cover_image: '',
  type: 'official',
  collect_count: 0,
  sort_order: 0,
  is_active: 1,
  book_ids: [] as number[],
});

// typeLabels：书单类型展示文案。
const typeLabels: Record<string, string> = { hot: '热门书单', official: '官方书单', user: '用户书单' };

// columns：书单列表表格列配置。
const columns = [
  { title: '封面', dataIndex: 'cover_image', width: 92 },
  { title: '标题', dataIndex: 'title' },
  { title: '类型', dataIndex: 'type', width: 100 },
  { title: '书籍数', dataIndex: 'books', width: 90 },
  { title: '收藏数', dataIndex: 'collect_count', width: 90 },
  { title: '排序', dataIndex: 'sort_order', width: 80 },
  { title: '上架', dataIndex: 'is_active', width: 80 },
  { title: '操作', dataIndex: 'action', width: 160 },
];

// selectedBookIds：编辑弹窗里选中的小说 ID 列表。
const selectedBookIds = computed<number[]>({
  get: () => editing.book_ids as number[],
  set: (value) => {
    editing.book_ids = value;
  },
});

// fetchList：拉取书单列表。
async function fetchList() {
  loading.value = true;
  try {
    list.value = (await booklistApi.list()) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// fetchBookOptions：拉取小说选项，供书单关联书籍使用。
async function fetchBookOptions() {
  const result = await bookApi.list({ current: 1, pageSize: 200 });
  bookOptions.value = (result.list as Array<Record<string, unknown>>).map((book) => ({
    id: Number(book.id),
    title: String(book.title || ''),
  }));
}

// openEdit：打开新增或编辑书单弹窗。
function openEdit(row?: Record<string, unknown>) {
  if (row) {
    Object.assign(editing, {
      ...row,
      book_ids: Array.isArray(row.books) ? row.books.map((book) => Number((book as Record<string, unknown>).id)) : [],
    });
  } else {
    Object.assign(editing, {
      id: null,
      title: '',
      description: '',
      cover_image: '',
      type: 'official',
      collect_count: 0,
      sort_order: 0,
      is_active: 1,
      book_ids: [],
    });
  }
  editVisible.value = true;
}

// onSubmit：保存书单配置。
async function onSubmit() {
  if (!editing.title) {
    message.error('请填写书单标题');
    return;
  }
  const payload = { ...editing, book_ids: selectedBookIds.value };
  if (editing.id) await booklistApi.update(Number(editing.id), payload);
  else await booklistApi.create(payload);
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

// toggleActive：切换书单上架状态。
async function toggleActive(id: number, current: number) {
  await booklistApi.setActive(id, current ? 0 : 1);
  message.success('已更新');
  fetchList();
}

// remove：删除指定书单。
function remove(id: number) {
  Modal.confirm({
    title: '确认删除该书单？',
    onOk: async () => {
      await booklistApi.remove(id);
      message.success('删除成功');
      fetchList();
    },
  });
}

onMounted(() => {
  void fetchList();
  void fetchBookOptions();
});
</script>

<template>
  <page-container title="书单管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增书单</a-button></template>

    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'cover_image'">
          <img v-if="record.cover_image" :src="String(record.cover_image)" class="cover" />
          <div v-else class="cover cover--empty">暂无</div>
        </template>
        <template v-else-if="column.dataIndex === 'type'">
          <a-tag>{{ typeLabels[String(record.type)] || record.type }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'books'">
          {{ Array.isArray(record.books) ? record.books.length : 0 }}
        </template>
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

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑书单' : '新增书单'" width="680px" @ok="onSubmit">
      <a-form class="admin-modal-form">
        <a-row :gutter="16">
          <a-col :span="12"><a-form-item label="书单标题"><a-input v-model:value="editing.title as string" /></a-form-item></a-col>
          <a-col :span="12"><a-form-item label="书单类型">
            <a-select v-model:value="editing.type">
              <a-select-option value="hot">热门书单</a-select-option>
              <a-select-option value="official">官方书单</a-select-option>
              <a-select-option value="user">用户书单</a-select-option>
            </a-select>
          </a-form-item></a-col>
          <a-col :span="24"><a-form-item label="封面图"><image-upload v-model="(editing.cover_image as string)" scene="image" preview /></a-form-item></a-col>
          <a-col :span="24"><a-form-item label="描述"><a-textarea v-model:value="editing.description as string" :rows="3" /></a-form-item></a-col>
          <a-col :span="24"><a-form-item label="关联书籍">
            <a-select v-model:value="selectedBookIds" mode="multiple" show-search option-filter-prop="label" placeholder="请选择书籍">
              <a-select-option v-for="book in bookOptions" :key="book.id" :value="book.id" :label="book.title">{{ book.title }}</a-select-option>
            </a-select>
          </a-form-item></a-col>
          <a-col :span="8"><a-form-item label="收藏数"><a-input-number v-model:value="editing.collect_count as number" :min="0" style="width: 100%" /></a-form-item></a-col>
          <a-col :span="8"><a-form-item label="排序"><a-input-number v-model:value="editing.sort_order as number" style="width: 100%" /></a-form-item></a-col>
          <a-col :span="8"><a-form-item label="上架"><a-switch v-model:checked="editing.is_active" :checked-value="1" :un-checked-value="0" /></a-form-item></a-col>
        </a-row>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.cover {
  width: 64px;
  height: 48px;
  object-fit: cover;
  border-radius: 4px;
}

.cover--empty {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  background: #f5f5f5;
  color: #aaa;
  font-size: 12px;
}
</style>
