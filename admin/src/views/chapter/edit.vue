<script setup lang="ts">
import { onMounted, reactive, ref, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { message } from 'ant-design-vue';
import { chapterApi } from '@/api/chapter';
import PageContainer from '@/components/PageContainer.vue';
import RichEditor from '@/components/RichEditor.vue';

const route = useRoute();
const router = useRouter();
const id = computed(() => (route.params.id ? Number(route.params.id) : null));
const bookIdQuery = computed(() => (route.query.bookId ? Number(route.query.bookId) : null));
const isEdit = computed(() => !!id.value);
const loading = ref(false);

const form = reactive({
  book_id: bookIdQuery.value || 0,
  title: '',
  content: '',
  is_free: 1 as 0 | 1,
  is_published: 1 as 0 | 1,
  sort_order: 0,
});

const wordCount = computed(() => form.content.replace(/\s+/g, '').length);

onMounted(async () => {
  if (id.value) {
    const detail = (await chapterApi.detail(id.value)) as Record<string, unknown>;
    Object.assign(form, {
      book_id: detail.book_id,
      title: detail.title,
      content: detail.content || '',
      is_free: detail.is_free,
      is_published: detail.is_published,
      sort_order: detail.sort_order,
    });
  }
});

async function onSubmit() {
  if (!form.book_id || !form.title || !form.content) {
    message.error('小说、标题、内容必填');
    return;
  }
  loading.value = true;
  try {
    if (isEdit.value) {
      await chapterApi.update(id.value!, { ...form });
      message.success('更新成功');
    } else {
      await chapterApi.create({ ...form });
      message.success('新增成功');
    }
    router.push({ path: '/chapter/list', query: { bookId: form.book_id } });
  } finally {
    loading.value = false;
  }
}
</script>

<template>
  <page-container :title="isEdit ? '编辑章节' : '新增章节'">
    <a-form layout="vertical" @submit.prevent="onSubmit" :model="form">
      <a-row :gutter="16">
        <a-col :xs="24" :md="6"><a-form-item label="所属小说ID"><a-input-number v-model:value="form.book_id" :min="1" style="width: 100%" /></a-form-item></a-col>
        <a-col :xs="24" :md="12"><a-form-item label="章节标题" required><a-input v-model:value="form.title" /></a-form-item></a-col>
        <a-col :xs="24" :md="6"><a-form-item label="序号"><a-input-number v-model:value="form.sort_order" style="width: 100%" /></a-form-item></a-col>
        <a-col :xs="12" :md="6"><a-form-item label="是否免费"><a-switch v-model:checked="form.is_free" :checked-value="1" :un-checked-value="0" /></a-form-item></a-col>
        <a-col :xs="12" :md="6"><a-form-item label="是否上架"><a-switch v-model:checked="form.is_published" :checked-value="1" :un-checked-value="0" /></a-form-item></a-col>
      </a-row>
      <a-form-item :label="`章节内容（${wordCount} 字）`" required>
        <rich-editor v-model="form.content" placeholder="请输入章节内容" :rows="24" textarea-class="chapter-content-editor" />
      </a-form-item>
      <a-form-item>
        <a-space>
          <a-button @click="router.back()">取消</a-button>
          <a-button type="primary" html-type="submit" :loading="loading">保存</a-button>
        </a-space>
      </a-form-item>
    </a-form>
  </page-container>
</template>

<style scoped>
.chapter-content-editor {
  min-height: 520px;
  resize: vertical;
}
</style>
