<script setup lang="ts">
import { computed, onMounted, reactive, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { Modal, message } from 'ant-design-vue';
import { chapterApi, type ImportChapter } from '@/api/chapter';
import { bookApi } from '@/api/book';
import { formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';

// route：当前路由对象，用于读取小说 id 查询参数。
const route = useRoute();
// router：路由跳转实例，用于进入章节编辑页。
const router = useRouter();
// bookId：当前筛选或导入章节时选中的小说 id。
const bookId = ref<number | null>(route.query.bookId ? Number(route.query.bookId) : null);
// keyword：章节名称搜索关键字。
const keyword = ref('');
// list：章节列表表格数据。
const list = ref<Record<string, unknown>[]>([]);
// pagination：章节列表分页状态。
const pagination = reactive({ current: 1, pageSize: 20, total: 0 });
// loading：章节列表加载状态。
const loading = ref(false);
// selected：表格中已选中的章节 id。
const selected = ref<number[]>([]);
// books：小说下拉选择数据。
const books = ref<Array<Record<string, unknown>>>([]);
// importVisible：txt 批量导入弹窗显示状态。
const importVisible = ref(false);
// importLoading：批量导入提交状态。
const importLoading = ref(false);
// IMPORT_BATCH_SIZE：txt 章节导入单批数量，低于后端 1000 章限制，避免请求过大。
const IMPORT_BATCH_SIZE = 500;
// importFileName：当前上传的 txt 文件名。
const importFileName = ref('');
// parsedChapters：从 txt 文件中解析出的章节列表。
const parsedChapters = ref<ImportChapter[]>([]);
// importProgress：txt 分批导入进度，用于大章节文件展示当前执行状态。
const importProgress = reactive({
  total: 0,
  imported: 0,
  currentBatch: 0,
  totalBatches: 0,
});
// importOptions：导入章节的默认发布配置。
const importOptions = reactive({ is_free: 1 as 0 | 1, is_published: 1 as 0 | 1 });
// fileInputRef：隐藏的 txt 文件选择框实例。
const fileInputRef = ref<HTMLInputElement | null>(null);

// previewChapters：导入弹窗中展示的章节预览数据，避免大文件预览过长。
const previewChapters = computed(() => parsedChapters.value.slice(0, 10));
// importBatchCount：当前解析章节需要拆分导入的批次数。
const importBatchCount = computed(() => Math.ceil(parsedChapters.value.length / IMPORT_BATCH_SIZE));
// importProgressPercent：txt 分批导入进度百分比。
const importProgressPercent = computed(() => (
  importProgress.total ? Math.round((importProgress.imported / importProgress.total) * 100) : 0
));

// columns：章节列表表格列配置。
const columns = [
  { title: '序号', dataIndex: 'sort_order', width: 80 },
  { title: '章节名', dataIndex: 'title' },
  { title: '字数', dataIndex: 'word_count', width: 100, responsive: ['md'] },
  { title: '免费', dataIndex: 'is_free', width: 80 },
  { title: '上架', dataIndex: 'is_published', width: 80 },
  { title: '更新时间', dataIndex: 'updated_at', responsive: ['lg'] },
  { title: '操作', dataIndex: 'action', width: 180 },
];

// previewColumns：txt 章节预览表格列配置。
const previewColumns = [
  { title: '序号', dataIndex: 'index', width: 70 },
  { title: '章节名', dataIndex: 'title' },
  { title: '字数', dataIndex: 'word_count', width: 100 },
];

// fetchBooks：获取小说下拉列表。
async function fetchBooks() {
  const res = await bookApi.list({ current: 1, pageSize: 50 });
  books.value = res.list as Array<Record<string, unknown>>;
}

// selectDefaultBook：路由未指定小说时，默认使用下拉列表第一本小说加载章节。
function selectDefaultBook() {
  if (bookId.value || !books.value.length) return;
  bookId.value = Number(books.value[0].id);
}

// fetchList：按当前小说和关键字获取章节列表。
async function fetchList() {
  if (!bookId.value) {
    list.value = [];
    pagination.total = 0;
    return;
  }
  loading.value = true;
  try {
    const res = await chapterApi.list({
      bookId: bookId.value,
      keyword: keyword.value || undefined,
      current: pagination.current,
      pageSize: pagination.pageSize,
    });
    list.value = res.list as Record<string, unknown>[];
    pagination.total = res.pagination.total;
  } finally {
    loading.value = false;
  }
}

// reset：重置章节搜索条件。
function reset() {
  keyword.value = '';
  pagination.current = 1;
  fetchList();
}

// batchPublish：批量设置章节上下架状态。
async function batchPublish(is_published: 0 | 1) {
  if (!selected.value.length) {
    message.warning('请先选择章节');
    return;
  }
  await chapterApi.batchPublish(selected.value, is_published);
  message.success('操作成功');
  selected.value = [];
  fetchList();
}

// remove：删除指定章节。
function remove(id: number) {
  Modal.confirm({
    title: '确认删除该章节？',
    onOk: async () => {
      await chapterApi.remove(id);
      message.success('删除成功');
      fetchList();
    },
  });
}

// calcWordCount：计算章节正文的中文字数，空白字符不计入。
function calcWordCount(content: string) {
  return content.replace(/\s+/g, '').length;
}

// isChapterTitle：判断某一行文本是否符合常见小说章节标题格式。
function isChapterTitle(line: string) {
  const title = line.trim();
  if (!title || title.length > 80) return false;
  return /^(第\s*[0-9０-９零〇一二两三四五六七八九十百千万]+\s*[章节卷回集部篇].*|序章|楔子|引子|前言|终章|尾声|后记|番外.*)$/i.test(title);
}

// decodeTxtFile：读取 txt 文件内容，并兼容 UTF-8 与 GB18030 编码。
async function decodeTxtFile(file: File) {
  const buffer = await file.arrayBuffer();
  const utf8Text = new TextDecoder('utf-8').decode(buffer);
  const replacementCount = (utf8Text.match(/\uFFFD/g) || []).length;
  if (replacementCount > 3) {
    try {
      return new TextDecoder('gb18030').decode(buffer);
    } catch {
      return utf8Text;
    }
  }
  return utf8Text;
}

// parseTxtChapters：将 txt 全文整理为章节数组。
function parseTxtChapters(text: string, fallbackTitle: string) {
  const normalizedText = text.replace(/^\uFEFF/, '').replace(/\r\n/g, '\n').replace(/\r/g, '\n');
  const lines = normalizedText.split('\n');
  const chapters: ImportChapter[] = [];
  let currentTitle = '';
  let currentContent: string[] = [];

  // pushCurrentChapter：把当前缓存的标题和正文加入解析结果。
  const pushCurrentChapter = () => {
    const content = currentContent.join('\n').trim();
    if (!currentTitle && !content) return;
    chapters.push({
      title: currentTitle || fallbackTitle,
      content,
    });
  };

  lines.forEach((line) => {
    if (isChapterTitle(line)) {
      pushCurrentChapter();
      currentTitle = line.trim();
      currentContent = [];
      return;
    }
    currentContent.push(line);
  });
  pushCurrentChapter();

  return chapters.filter((chapter) => chapter.title.trim() && chapter.content.trim());
}

// chooseTxtFile：打开 txt 文件选择框。
function chooseTxtFile() {
  fileInputRef.value?.click();
}

// handleTxtFileChange：读取并解析管理员选择的 txt 文件。
async function handleTxtFileChange(event: Event) {
  const input = event.target as HTMLInputElement;
  const file = input.files?.[0];
  input.value = '';
  if (!file) return;
  if (!file.name.toLowerCase().endsWith('.txt')) {
    message.warning('请上传 txt 文件');
    return;
  }
  importFileName.value = file.name;
  const fallbackTitle = file.name.replace(/\.txt$/i, '') || '正文';
  const text = await decodeTxtFile(file);
  parsedChapters.value = parseTxtChapters(text, fallbackTitle);
  if (!parsedChapters.value.length) {
    message.warning('没有解析到有效章节');
    return;
  }
  message.success(`已解析 ${parsedChapters.value.length} 个章节`);
}

// openImportModal：打开批量导入弹窗。
function openImportModal() {
  if (!bookId.value) {
    message.warning('请先选择所属小说');
    return;
  }
  importVisible.value = true;
}

// resetImportState：清空 txt 导入弹窗状态。
function resetImportState() {
  importFileName.value = '';
  parsedChapters.value = [];
  importProgress.total = 0;
  importProgress.imported = 0;
  importProgress.currentBatch = 0;
  importProgress.totalBatches = 0;
  importOptions.is_free = 1;
  importOptions.is_published = 1;
}

// submitImport：确认后将解析出的章节批量提交到后端。
async function submitImport() {
  if (!bookId.value) {
    message.warning('请先选择所属小说');
    return;
  }
  if (!parsedChapters.value.length) {
    message.warning('请先上传并解析 txt 文件');
    return;
  }
  importLoading.value = true;
  importProgress.total = parsedChapters.value.length;
  importProgress.imported = 0;
  importProgress.currentBatch = 0;
  importProgress.totalBatches = importBatchCount.value;
  try {
    let importedCount = 0;
    for (let start = 0; start < parsedChapters.value.length; start += IMPORT_BATCH_SIZE) {
      const batchIndex = Math.floor(start / IMPORT_BATCH_SIZE) + 1;
      const batchChapters = parsedChapters.value.slice(start, start + IMPORT_BATCH_SIZE);
      importProgress.currentBatch = batchIndex;
      const res = await chapterApi.batchImport({
        book_id: bookId.value,
        chapters: batchChapters,
        is_free: importOptions.is_free,
        is_published: importOptions.is_published,
      });
      importedCount += res.count;
      importProgress.imported = importedCount;
    }
    message.success(`成功导入 ${importedCount} 个章节`);
    importVisible.value = false;
    resetImportState();
    pagination.current = 1;
    fetchList();
  } finally {
    importLoading.value = false;
  }
}

watch(bookId, () => {
  pagination.current = 1;
  selected.value = [];
  fetchList();
});

onMounted(async () => {
  await fetchBooks();
  selectDefaultBook();
  fetchList();
});
</script>

<template>
  <page-container title="章节管理">
    <template #extra>
      <a-space wrap>
        <a-button @click="batchPublish(1)">批量上架</a-button>
        <a-button @click="batchPublish(0)">批量下架</a-button>
        <a-button :disabled="!bookId" @click="openImportModal">导入 txt</a-button>
        <a-button type="primary" :disabled="!bookId" @click="router.push({ path: '/chapter/edit', query: { bookId } })">新增章节</a-button>
      </a-space>
    </template>

    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="所属小说">
        <a-select
          v-model:value="bookId"
          placeholder="请选择"
          allow-clear
          style="width: 220px"
          show-search
          :filter-option="(input: string, opt: any) => String(opt.label).toLowerCase().includes(input.toLowerCase())"
        >
          <a-select-option v-for="b in books" :key="b.id" :value="b.id" :label="b.title">{{ b.title }}</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="章节名">
        <a-input v-model:value="keyword" placeholder="请输入" allow-clear />
      </a-form-item>
    </search-form>

    <a-table
      :columns="columns"
      :data-source="list"
      :row-selection="{ selectedRowKeys: selected, onChange: (keys: number[]) => (selected = keys) }"
      :pagination="false"
      :loading="loading"
      row-key="id"
      :scroll="{ x: 'max-content' }"
    >
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'is_free'">
          <a-tag :color="record.is_free ? 'green' : 'orange'">{{ record.is_free ? '免费' : 'VIP' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'is_published'">
          <a-tag :color="record.is_published ? 'blue' : 'default'">{{ record.is_published ? '已上架' : '已下架' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'updated_at'">{{ formatDateTime(String(record.updated_at)) }}</template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4">
            <a-button type="link" size="small" @click="router.push({ path: `/chapter/edit/${record.id}`, query: { bookId: bookId || record.book_id } })">编辑</a-button>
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
      @change="(p: number, ps: number) => { pagination.current = p; pagination.pageSize = ps; fetchList(); }"
    />

    <a-modal
      v-model:open="importVisible"
      title="导入 txt 章节"
      width="760px"
      :confirm-loading="importLoading"
      :ok-button-props="{ disabled: !parsedChapters.length || importLoading }"
      ok-text="确认导入"
      @ok="submitImport"
      @cancel="resetImportState"
    >
      <div class="import-toolbar">
        <a-button @click="chooseTxtFile">选择 txt 文件</a-button>
        <span class="file-name">{{ importFileName || '未选择文件' }}</span>
        <input ref="fileInputRef" class="file-input" type="file" accept=".txt,text/plain" @change="handleTxtFileChange" />
      </div>

      <a-form class="admin-modal-form import-options">
        <a-form-item label="免费">
          <a-switch v-model:checked="importOptions.is_free" :checked-value="1" :un-checked-value="0" />
        </a-form-item>
        <a-form-item label="上架">
          <a-switch v-model:checked="importOptions.is_published" :checked-value="1" :un-checked-value="0" />
        </a-form-item>
      </a-form>

      <a-alert
        v-if="parsedChapters.length"
        class="import-summary"
        type="success"
        :message="`已识别 ${parsedChapters.length} 个章节，将按每批 ${IMPORT_BATCH_SIZE} 章分 ${importBatchCount} 批导入，预览前 ${previewChapters.length} 个`"
        show-icon
      />

      <div v-if="importLoading" class="import-progress">
        <a-progress :percent="importProgressPercent" />
        <div class="text-secondary">
          第 {{ importProgress.currentBatch }} / {{ importProgress.totalBatches }} 批，已导入 {{ importProgress.imported }} / {{ importProgress.total }} 章
        </div>
      </div>

      <a-table
        v-if="parsedChapters.length"
        size="small"
        :columns="previewColumns"
        :data-source="previewChapters.map((chapter, index) => ({ ...chapter, index: index + 1, word_count: calcWordCount(chapter.content) }))"
        :pagination="false"
        row-key="index"
        :scroll="{ y: 280 }"
      />
    </a-modal>
  </page-container>
</template>

<style scoped>
.pager {
  margin-top: 16px;
  text-align: right;
}

.import-toolbar {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
}

.file-name {
  color: #666;
  word-break: break-all;
}

.file-input {
  display: none;
}

.import-options {
  margin-bottom: 16px;
}

.import-summary {
  margin-bottom: 12px;
}

.import-progress {
  margin-bottom: 12px;
}
</style>
