<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue';
import { message } from 'ant-design-vue';
import { bookApi } from '@/api/book';
import { homeConfigApi } from '@/api/homeConfig';
import PageContainer from '@/components/PageContainer.vue';

// BookOption：后台可选小说项。
interface BookOption {
  id: number;
  title: string;
}

// list：频道配置原始列表。
const list = ref<Array<Record<string, unknown>>>([]);
// bookOptions：频道位关联小说下拉选项。
const bookOptions = ref<BookOption[]>([]);
// loading：列表加载状态。
const loading = ref(false);
// channelMap：频道 key 与展示文案映射。
const channelMap: Record<string, string> = {
  recommend: '推荐',
  male: '男生',
  female: '女生',
  publish: '出版',
};
// editingRows：可直接编辑的频道配置草稿。
const editingRows = reactive<Array<Record<string, unknown>>>([]);

// columns：表格列配置。
const columns = [
  { title: '位置', dataIndex: 'slot_index', width: 80 },
  { title: '频道', dataIndex: 'channel_key', width: 140 },
  { title: '小说', dataIndex: 'book', width: 260 },
  { title: '排序', dataIndex: 'sort_order', width: 80 },
  { title: '启用', dataIndex: 'is_active', width: 80 },
];

// fetchList：拉取频道配置列表。
async function fetchList(): Promise<void> {
  loading.value = true;
  try {
    list.value = (await homeConfigApi.list()) as Array<Record<string, unknown>>;
    editingRows.splice(
      0,
      editingRows.length,
      ...list.value.map((item) => ({
        ...item,
        book_id: item.book_id ?? null,
        sort_order: item.sort_order ?? 0,
        is_active: item.is_active ?? 1,
      }))
    );
  } finally {
    loading.value = false;
  }
}

// fetchBookOptions：拉取小说选项，供频道位关联。
async function fetchBookOptions(): Promise<void> {
  const result = await bookApi.list({ current: 1, pageSize: 200 });
  bookOptions.value = (result.list as Array<Record<string, unknown>>).map((book) => ({
    id: Number(book.id),
    title: String(book.title || ''),
  }));
}

// save：保存频道配置。
async function save(): Promise<void> {
  const items = editingRows.map((item) => ({
    slot_index: Number(item.slot_index),
    channel_key: String(item.channel_key || ''),
    book_id: item.book_id === null || item.book_id === '' ? null : Number(item.book_id),
    sort_order: Number(item.sort_order || 0),
    is_active: Number(item.is_active) ? 1 : 0,
  }));
  await homeConfigApi.update(items);
  message.success('保存成功');
  await fetchList();
}

// getBookTitle：根据小说 ID 获取标题。
function getBookTitle(bookId: number | null | undefined): string {
  if (!bookId) return '未配置';
  return bookOptions.value.find((item) => item.id === bookId)?.title || `ID ${bookId}`;
}

// currentRows：优先显示编辑草稿，否则显示列表数据。
const currentRows = computed(() => (editingRows.length ? editingRows : list.value));

onMounted(() => {
  void fetchList();
  void fetchBookOptions();
});
</script>

<template>
  <page-container title="频道配置">
    <template #extra>
      <a-button type="primary" @click="save">保存配置</a-button>
    </template>

    <a-alert
      type="info"
      show-icon
      message="这里管理小程序首页顶部频道和对应推荐书籍。保存后，小程序首页会直接读取这份配置。"
      style="margin-bottom: 16px"
    />

    <a-table :columns="columns" :data-source="currentRows" :pagination="false" row-key="slot_index" :loading="loading">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'slot_index'">
          {{ Number(record.slot_index) + 1 }}
        </template>
        <template v-else-if="column.dataIndex === 'channel_key'">
          <a-select v-model:value="record.channel_key" style="width: 100%">
            <a-select-option v-for="(label, key) in channelMap" :key="key" :value="key">{{ label }}</a-select-option>
          </a-select>
        </template>
        <template v-else-if="column.dataIndex === 'book'">
          <a-select v-model:value="record.book_id" style="width: 100%" show-search option-filter-prop="label" placeholder="请选择小说">
            <a-select-option :value="null" label="未配置">未配置</a-select-option>
            <a-select-option v-for="book in bookOptions" :key="book.id" :value="book.id" :label="book.title">{{ book.title }}</a-select-option>
          </a-select>
        </template>
        <template v-else-if="column.dataIndex === 'sort_order'">
          <a-input-number v-model:value="record.sort_order" :min="0" style="width: 100%" />
        </template>
        <template v-else-if="column.dataIndex === 'is_active'">
          <a-switch v-model:checked="record.is_active" :checked-value="1" :un-checked-value="0" />
        </template>
      </template>
    </a-table>
  </page-container>
</template>
