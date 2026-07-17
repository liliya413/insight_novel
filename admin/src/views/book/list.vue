<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import { Modal, message } from 'ant-design-vue';
import { bookApi } from '@/api/book';
import { categoryApi } from '@/api/category';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

const router = useRouter();

const filter = reactive({
  keyword: '',
  author: '',
  categoryId: undefined as number | undefined,
  status: undefined as string | undefined,
  isRecommended: undefined as 0 | 1 | undefined,
});

const list = ref<Record<string, unknown>[]>([]);
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
const loading = ref(false);
const categories = ref<Array<{ id: number; name: string }>>([]);

async function fetchList() {
  loading.value = true;
  try {
    const res = await bookApi.list({
      ...filter,
      current: pagination.current,
      pageSize: pagination.pageSize,
    });
    list.value = res.list as Record<string, unknown>[];
    pagination.total = res.pagination.total;
  } finally {
    loading.value = false;
  }
}

function reset() {
  filter.keyword = '';
  filter.author = '';
  filter.categoryId = undefined;
  filter.status = undefined;
  filter.isRecommended = undefined;
  pagination.current = 1;
  fetchList();
}

function onPageChange(p: number, ps: number) {
  pagination.current = p;
  pagination.pageSize = ps;
  fetchList();
}

async function toggleRecommend(id: number, current: number) {
  await bookApi.setRecommended(id, current ? 0 : 1);
  message.success('操作成功');
  fetchList();
}

async function setStatus(id: number, status: string) {
  await bookApi.setStatus(id, status);
  message.success('已更新');
  fetchList();
}

function remove(id: number) {
  Modal.confirm({
    title: '确认删除该小说？',
    onOk: async () => {
      await bookApi.remove(id);
      message.success('删除成功');
      fetchList();
    },
  });
}

const columns = [
  { title: '封面', dataIndex: 'cover_image', width: 80 },
  { title: '书名', dataIndex: 'title' },
  { title: '作者', dataIndex: 'author_name', responsive: ['md'] },
  { title: '分类', dataIndex: 'category_name', responsive: ['md'] },
  { title: '字数', dataIndex: 'word_count', responsive: ['lg'] },
  { title: '状态', dataIndex: 'status' },
  { title: '推荐', dataIndex: 'is_recommended', width: 80 },
  { title: '阅读量', dataIndex: 'view_count', responsive: ['lg'] },
  { title: '更新时间', dataIndex: 'updated_at', responsive: ['lg'] },
  { title: '操作', dataIndex: 'action', width: 240 },
];

onMounted(async () => {
  categories.value = (await categoryApi.list()) as Array<{ id: number; name: string }>;
  fetchList();
});
</script>

<template>
  <page-container title="小说管理">
    <template #extra>
      <a-button type="primary" @click="router.push('/book/edit')">新增小说</a-button>
    </template>

    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="书名"><a-input v-model:value="filter.keyword" placeholder="请输入" allow-clear /></a-form-item>
      <a-form-item label="作者"><a-input v-model:value="filter.author" placeholder="作者名" allow-clear /></a-form-item>
      <a-form-item label="分类">
        <a-select v-model:value="filter.categoryId" placeholder="全部" allow-clear style="width: 140px">
          <a-select-option v-for="c in categories" :key="c.id" :value="c.id">{{ c.name }}</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option value="serializing">连载中</a-select-option>
          <a-select-option value="completed">已完结</a-select-option>
          <a-select-option value="paused">暂停</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="推荐">
        <a-select v-model:value="filter.isRecommended" placeholder="全部" allow-clear style="width: 100px">
          <a-select-option :value="1">已推荐</a-select-option>
          <a-select-option :value="0">未推荐</a-select-option>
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
        <template v-if="column.dataIndex === 'cover_image'">
          <img v-if="record.cover_image" :src="record.cover_image" class="cover" />
          <div v-else class="cover cover--placeholder">暂无</div>
        </template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag v-if="record.status === 'serializing'" color="blue">连载中</a-tag>
          <a-tag v-else-if="record.status === 'completed'" color="green">已完结</a-tag>
          <a-tag v-else color="orange">暂停</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'is_recommended'">
          <a-switch :checked="!!record.is_recommended" @change="toggleRecommend(Number(record.id), Number(record.is_recommended))" />
        </template>
        <template v-else-if="column.dataIndex === 'updated_at'">{{ formatDateTime(String(record.updated_at)) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4" wrap>
            <a-button type="link" size="small" @click="router.push(`/book/edit/${record.id}`)">编辑</a-button>
            <a-button type="link" size="small" @click="router.push({ path: '/chapter/list', query: { bookId: record.id } })">章节</a-button>
            <a-dropdown>
              <a-button type="link" size="small">更多</a-button>
              <template #overlay>
                <a-menu>
                  <a-menu-item @click="setStatus(Number(record.id), 'serializing')">设为连载中</a-menu-item>
                  <a-menu-item @click="setStatus(Number(record.id), 'completed')">设为已完结</a-menu-item>
                  <a-menu-item @click="setStatus(Number(record.id), 'paused')">设为暂停</a-menu-item>
                </a-menu>
              </template>
            </a-dropdown>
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
      :page-size-options="['10', '20', '50']"
      show-size-changer
      :show-total="(t: number) => `共 ${t} 条`"
      @change="onPageChange"
    />
  </page-container>
</template>

<style scoped>
.cover { width: 56px; height: 72px; object-fit: cover; border-radius: 4px; }
.cover--placeholder {
  display: inline-flex; align-items: center; justify-content: center;
  background: #f5f5f5; color: #aaa; font-size: 12px;
}
.pager { margin-top: 16px; text-align: right; }
</style>
