<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { bannerApi } from '@/api/banner';
import { bookApi } from '@/api/book';
import { formatDate } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';

// BannerTimeRange：轮播图生效时间范围，空数组表示长期有效。
type BannerTimeRange = [string, string] | [];

// BookOption：轮播图可关联的小说下拉选项。
interface BookOption {
  id: number;
  title: string;
}

// list：轮播图表格数据。
const list = ref<Array<Record<string, unknown>>>([]);
// bookOptions：后台小说列表，用于选择轮播图需要跳转的小说。
const bookOptions = ref<BookOption[]>([]);
// loading：轮播图列表加载状态。
const loading = ref(false);
// editVisible：新增/编辑轮播图弹窗显示状态。
const editVisible = ref(false);
// effectiveTimeRange：弹窗内的生效时间范围，保存时拆分为 start_time/end_time。
const effectiveTimeRange = ref<BannerTimeRange>([]);
// rangePickerKey：每次打开弹窗时刷新日期范围组件，避免面板保留上一次选择状态。
const rangePickerKey = ref(0);
// editing：当前新增/编辑中的轮播图表单数据。
const editing = reactive<Record<string, unknown>>({
  id: null,
  title: '',
  image_url: '',
  link_type: 'none',
  link_target: '',
  book_id: null,
  sort_order: 0,
  start_time: null,
  end_time: null,
  is_active: 1,
});

// columns：轮播图表格列配置。
const columns = [
  { title: '封面', dataIndex: 'image_url', width: 120 },
  { title: '标题', dataIndex: 'title' },
  { title: '跳转类型', dataIndex: 'link_type', width: 100 },
  { title: '排序', dataIndex: 'sort_order', width: 80 },
  { title: '生效时间', dataIndex: 'start_time', responsive: ['md'] },
  { title: '状态', dataIndex: 'is_active', width: 80 },
  { title: '操作', dataIndex: 'action', width: 160 },
];

// fetchList：获取轮播图列表。
async function fetchList() {
  loading.value = true;
  try {
    list.value = (await bannerApi.list()) as Array<Record<string, unknown>>;
  } finally {
    loading.value = false;
  }
}

// resetEditing：重置轮播图编辑表单。
function resetEditing(row?: Record<string, unknown>) {
  const startDate = row?.start_time ? formatDate(row.start_time as string) : '';
  const endDate = row?.end_time ? formatDate(row.end_time as string) : '';
  effectiveTimeRange.value = startDate && endDate ? [startDate, endDate] : [];
  Object.assign(editing, row || {
    id: null,
    title: '',
    image_url: '',
    link_type: 'none',
    link_target: '',
    book_id: null,
    sort_order: 0,
    start_time: null,
    end_time: null,
    is_active: 1,
  });
  if (row && String(row.link_type) === 'book') {
    // configuredBookId：兼容历史数据中仅保存 link_target、未保存 book_id 的轮播图。
    const configuredBookId = Number(row.book_id || row.link_target);
    editing.book_id = Number.isInteger(configuredBookId) && configuredBookId > 0 ? configuredBookId : null;
  }
}

// fetchBookOptions：获取可关联的小说列表，避免管理员手工填写错误 ID。
async function fetchBookOptions(): Promise<void> {
  const result = await bookApi.list({ current: 1, pageSize: 200 });
  bookOptions.value = (result.list as Array<Record<string, unknown>>).map((book) => ({
    id: Number(book.id),
    title: String(book.title || ''),
  }));
}

// openEdit：打开新增或编辑轮播图弹窗。
function openEdit(row?: Record<string, unknown>) {
  resetEditing(row);
  rangePickerKey.value += 1;
  editVisible.value = true;
}

// formatEffectiveTime：格式化列表中的生效时间，未设置时展示为长期有效。
function formatEffectiveTime(record: Record<string, unknown>): string {
  const startDate = record.start_time ? formatDate(record.start_time as string) : '';
  const endDate = record.end_time ? formatDate(record.end_time as string) : '';
  if (startDate && endDate) return `${startDate} ~ ${endDate}`;
  if (startDate) return `${startDate} 起`;
  if (endDate) return `截至 ${endDate}`;
  return '长期有效';
}

// onSubmit：保存轮播图表单。
async function onSubmit() {
  if (!editing.image_url) {
    message.error('请上传图片');
    return;
  }
  const payload: Record<string, unknown> = { ...editing };
  if (editing.link_type === 'book') {
    // selectedBookId：管理员在下拉框中选择的目标小说 ID。
    const selectedBookId = Number(editing.book_id);
    if (!Number.isInteger(selectedBookId) || selectedBookId <= 0) {
      message.error('请选择需要跳转的小说');
      return;
    }
    payload.book_id = selectedBookId;
    payload.link_target = String(selectedBookId);
  } else if (editing.link_type === 'external') {
    if (!String(editing.link_target || '').trim()) {
      message.error('请填写外链地址');
      return;
    }
    payload.book_id = null;
  } else {
    payload.book_id = null;
    payload.link_target = null;
  }
  const [startDate, endDate] = effectiveTimeRange.value;
  payload.start_time = startDate ? `${startDate} 00:00:00` : null;
  payload.end_time = endDate ? `${endDate} 23:59:59` : null;
  if (editing.id) await bannerApi.update(Number(editing.id), payload);
  else await bannerApi.create(payload);
  message.success('保存成功');
  editVisible.value = false;
  fetchList();
}

// toggleStatus：切换轮播图启用状态。
async function toggleStatus(id: number, current: number) {
  await bannerApi.setStatus(id, current ? 0 : 1);
  message.success('已更新');
  fetchList();
}

// remove：删除指定轮播图。
function remove(id: number) {
  Modal.confirm({
    title: '确认删除？',
    onOk: async () => {
      await bannerApi.remove(id);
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
  <page-container title="轮播图管理">
    <template #extra><a-button type="primary" @click="openEdit()">新增轮播图</a-button></template>
    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'image_url'">
          <a-image :src="String(record.image_url)" :width="96" :height="48" class="banner-thumb" />
        </template>
        <template v-else-if="column.dataIndex === 'start_time'">
          {{ formatEffectiveTime(record) }}
        </template>
        <template v-else-if="column.dataIndex === 'is_active'">
          <a-switch :checked="!!record.is_active" @change="toggleStatus(Number(record.id), Number(record.is_active))" />
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space>
            <a-button type="link" size="small" @click="openEdit(record)">编辑</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-modal v-model:open="editVisible" :title="editing.id ? '编辑轮播图' : '新增轮播图'" @ok="onSubmit" width="640px">
      <a-form class="admin-modal-form">
        <a-form-item label="封面图">
          <image-upload v-model="(editing.image_url as string)" scene="banner" preview />
        </a-form-item>
        <a-form-item label="标题"><a-input v-model:value="editing.title as string" /></a-form-item>
        <a-form-item label="跳转类型">
          <a-select v-model:value="editing.link_type">
            <a-select-option value="none">无</a-select-option>
            <a-select-option value="book">书籍</a-select-option>
            <a-select-option value="external">外链</a-select-option>
          </a-select>
        </a-form-item>
        <a-form-item v-if="editing.link_type === 'book'" label="目标小说">
          <a-select
            v-model:value="editing.book_id"
            show-search
            option-filter-prop="label"
            placeholder="请选择小说"
          >
            <a-select-option v-for="book in bookOptions" :key="book.id" :value="book.id" :label="book.title">
              {{ book.title }}（ID: {{ book.id }}）
            </a-select-option>
          </a-select>
        </a-form-item>
        <a-form-item v-else-if="editing.link_type === 'external'" label="外链地址">
          <a-input v-model:value="editing.link_target as string" placeholder="请输入 URL" />
        </a-form-item>
        <a-form-item label="排序"><a-input-number v-model:value="editing.sort_order as number" style="width: 100%" /></a-form-item>
        <a-form-item label="生效时间">
          <a-range-picker
            :key="rangePickerKey"
            v-model:value="effectiveTimeRange"
            value-format="YYYY-MM-DD"
            style="width: 100%"
          />
        </a-form-item>
        <a-form-item label="启用"><a-switch v-model:checked="editing.is_active" :checked-value="1" :un-checked-value="0" /></a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.banner-thumb :deep(img) {
  border-radius: 4px;
  object-fit: cover;
}
</style>
