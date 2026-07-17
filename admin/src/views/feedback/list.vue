<script setup lang="ts">
import { computed, onMounted, reactive, ref } from 'vue';
import { Modal, message } from 'ant-design-vue';
import { feedbackApi, type FeedbackItem, type FeedbackStatus } from '@/api/feedback';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

// statusOptions：反馈处理状态选项。
const statusOptions: Array<{ label: string; value: FeedbackStatus; color: string }> = [
  { label: '待处理', value: 'pending', color: 'orange' },
  { label: '处理中', value: 'processing', color: 'blue' },
  { label: '已解决', value: 'resolved', color: 'green' },
  { label: '已关闭', value: 'closed', color: 'default' },
];

// typeOptions：反馈类型筛选选项。
const typeOptions = [
  { label: '建议', value: 'advice' },
  { label: '问题', value: 'bug' },
  { label: '投诉', value: 'complaint' },
  { label: '其他', value: 'other' },
];

// filter：反馈列表筛选条件。
const filter = reactive<{ keyword: string; status?: FeedbackStatus; type?: string }>({
  keyword: '',
  status: undefined,
  type: undefined,
});
// list：反馈列表数据。
const list = ref<FeedbackItem[]>([]);
// pagination：分页查询参数和总数。
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
// loading：列表加载状态。
const loading = ref(false);
// modalOpen：处理弹窗显示状态。
const modalOpen = ref(false);
// currentFeedback：当前正在处理的反馈。
const currentFeedback = ref<FeedbackItem | null>(null);
// handleForm：处理反馈提交表单。
const handleForm = reactive<{ status: FeedbackStatus; reply: string }>({ status: 'processing', reply: '' });

// statusMap：状态值到展示配置的映射。
const statusMap = computed(() => Object.fromEntries(statusOptions.map((item) => [item.value, item])));
// typeMap：类型值到中文文案的映射。
const typeMap = computed(() => Object.fromEntries(typeOptions.map((item) => [item.value, item.label])));

// fetchList：按当前筛选和分页条件读取反馈列表。
async function fetchList(): Promise<void> {
  loading.value = true;
  try {
    const res = await feedbackApi.list({
      ...filter,
      current: pagination.current,
      pageSize: pagination.pageSize,
    });
    list.value = res.list;
    pagination.total = res.pagination.total;
  } finally {
    loading.value = false;
  }
}

// reset：重置筛选条件并刷新列表。
function reset(): void {
  filter.keyword = '';
  filter.status = undefined;
  filter.type = undefined;
  pagination.current = 1;
  void fetchList();
}

// openHandle：打开反馈处理弹窗并回填当前反馈信息。
function openHandle(record: FeedbackItem): void {
  currentFeedback.value = record;
  handleForm.status = record.status === 'pending' ? 'processing' : record.status;
  handleForm.reply = record.reply || '';
  modalOpen.value = true;
}

// submitHandle：提交反馈处理状态和回复。
async function submitHandle(): Promise<void> {
  if (!currentFeedback.value) return;
  await feedbackApi.updateStatus(currentFeedback.value.id, {
    status: handleForm.status,
    reply: handleForm.reply.trim(),
  });
  message.success('处理成功');
  modalOpen.value = false;
  await fetchList();
}

// remove：删除指定反馈。
function remove(id: number): void {
  Modal.confirm({
    title: '确认删除这条反馈？',
    onOk: async () => {
      await feedbackApi.remove(id);
      message.success('删除成功');
      await fetchList();
    },
  });
}

// columns：反馈表格列配置。
const columns = [
  { title: '标题', dataIndex: 'title', width: 220 },
  { title: '类型', dataIndex: 'type', width: 90 },
  { title: '用户', dataIndex: 'user_nickname', width: 140, responsive: ['md'] },
  { title: '联系方式', dataIndex: 'contact', width: 160, responsive: ['lg'] },
  { title: '状态', dataIndex: 'status', width: 100 },
  { title: '提交时间', dataIndex: 'created_at', width: 170, responsive: ['md'] },
  { title: '处理人', dataIndex: 'handler_username', width: 120, responsive: ['lg'] },
  { title: '操作', dataIndex: 'action', width: 150, fixed: 'right' as const },
];

onMounted(fetchList);
</script>

<template>
  <page-container title="反馈管理">
    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="关键词">
        <a-input v-model:value="filter.keyword" allow-clear placeholder="标题、内容、用户" />
      </a-form-item>
      <a-form-item label="类型">
        <a-select v-model:value="filter.type" allow-clear placeholder="全部" style="width: 120px">
          <a-select-option v-for="item in typeOptions" :key="item.value" :value="item.value">
            {{ item.label }}
          </a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" allow-clear placeholder="全部" style="width: 120px">
          <a-select-option v-for="item in statusOptions" :key="item.value" :value="item.value">
            {{ item.label }}
          </a-select-option>
        </a-select>
      </a-form-item>
    </search-form>

    <a-table
      :columns="columns"
      :data-source="list"
      :pagination="false"
      row-key="id"
      :loading="loading"
      :scroll="{ x: 'max-content' }"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'title'">
          <a-typography-paragraph class="feedback-title" :ellipsis="{ rows: 1, tooltip: record.title }">
            {{ record.title }}
          </a-typography-paragraph>
          <a-typography-paragraph class="feedback-content" :ellipsis="{ rows: 2, tooltip: record.content }">
            {{ record.content }}
          </a-typography-paragraph>
        </template>
        <template v-else-if="column.dataIndex === 'type'">
          {{ typeMap[record.type] || record.type }}
        </template>
        <template v-else-if="column.dataIndex === 'user_nickname'">
          {{ record.user_nickname || record.user_phone || '游客' }}
        </template>
        <template v-else-if="column.dataIndex === 'contact'">
          {{ record.contact || '-' }}
        </template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag :color="statusMap[record.status]?.color">
            {{ statusMap[record.status]?.label || record.status }}
          </a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'created_at'">
          {{ formatDateTime(record.created_at) }}
        </template>
        <template v-else-if="column.dataIndex === 'handler_username'">
          {{ record.handler_username || '-' }}
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4">
            <a-button type="link" size="small" @click="openHandle(record as FeedbackItem)">处理</a-button>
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
      :show-total="(total: number) => `共 ${total} 条`"
      @change="(page: number, pageSize: number) => { pagination.current = page; pagination.pageSize = pageSize; fetchList(); }"
    />

    <a-modal v-model:open="modalOpen" title="处理反馈" ok-text="保存" @ok="submitHandle">
      <a-descriptions v-if="currentFeedback" :column="1" size="small" bordered class="mb-md">
        <a-descriptions-item label="标题">{{ currentFeedback.title }}</a-descriptions-item>
        <a-descriptions-item label="内容">{{ currentFeedback.content }}</a-descriptions-item>
        <a-descriptions-item label="联系方式">{{ currentFeedback.contact || '-' }}</a-descriptions-item>
      </a-descriptions>
      <a-form layout="vertical">
        <a-form-item label="处理状态">
          <a-select v-model:value="handleForm.status">
            <a-select-option v-for="item in statusOptions" :key="item.value" :value="item.value">
              {{ item.label }}
            </a-select-option>
          </a-select>
        </a-form-item>
        <a-form-item label="回复内容">
          <a-textarea v-model:value="handleForm.reply" :rows="4" placeholder="可填写处理结果或回复说明" />
        </a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.feedback-title {
  margin-bottom: 4px;
  font-weight: 600;
}

.feedback-content {
  margin-bottom: 0;
  color: #6b7280;
}

.pager {
  margin-top: 16px;
  text-align: right;
}
</style>
