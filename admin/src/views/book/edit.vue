<script setup lang="ts">
import { onMounted, reactive, ref, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { message } from 'ant-design-vue';
import { bookApi } from '@/api/book';
import { categoryApi, tagApi } from '@/api/category';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';
import RichEditor from '@/components/RichEditor.vue';

const route = useRoute();
const router = useRouter();
const id = computed(() => (route.params.id ? Number(route.params.id) : null));
const isEdit = computed(() => !!id.value);

// createAuthorUsername：新增小说时自动生成作者 username，避免后台手动填写数字作者 ID。
function createAuthorUsername(): string {
  return `author_${crypto.randomUUID()}`;
}

const loading = ref(false);
const form = reactive({
  title: '',
  author_id: undefined as number | undefined,
  author_username: createAuthorUsername(),
  category_id: undefined as number | undefined,
  cover_image: '',
  description: '',
  status: 'serializing',
  is_recommended: 0 as 0 | 1,
  is_vip: 0 as 0 | 1,
  sort_weight: 0,
  tag_ids: [] as number[],
});

const categories = ref<Array<{ id: number; name: string }>>([]);
const tags = ref<Array<{ id: number; name: string }>>([]);

onMounted(async () => {
  categories.value = (await categoryApi.list()) as Array<{ id: number; name: string }>;
  tags.value = (await tagApi.list()) as Array<{ id: number; name: string }>;
  if (id.value) {
    const detail = (await bookApi.detail(id.value)) as Record<string, unknown>;
    Object.assign(form, {
      title: detail.title,
      author_id: detail.author_id,
      author_username: String(detail.author_username || ''),
      category_id: detail.category_id,
      cover_image: detail.cover_image || '',
      description: detail.description || '',
      status: detail.status,
      is_recommended: detail.is_recommended,
      is_vip: detail.is_vip,
      sort_weight: detail.sort_weight,
      tag_ids: ((detail.tags as Array<{ id: number }>) || []).map((t) => t.id),
    });
  }
});

async function onSubmit() {
  if (!form.title || !form.author_username || !form.category_id) {
    message.error('书名、作者 username、分类必填');
    return;
  }
  loading.value = true;
  try {
    if (isEdit.value) {
      await bookApi.update(id.value!, { ...form });
      message.success('更新成功');
    } else {
      const { author_id: _authorId, ...createPayload } = form;
      void _authorId;
      await bookApi.create({ ...createPayload });
      message.success('创建成功');
    }
    router.push('/book/list');
  } finally {
    loading.value = false;
  }
}
</script>

<template>
  <page-container :title="isEdit ? '编辑小说' : '新增小说'">
    <a-form layout="vertical" @submit.prevent="onSubmit" :model="form">
      <a-row :gutter="24">
        <a-col :xs="24" :md="6">
          <a-form-item label="封面">
            <image-upload v-model="form.cover_image" scene="novelCover" preview />
          </a-form-item>
        </a-col>
        <a-col :xs="24" :md="18">
          <a-row :gutter="16">
            <a-col :xs="24" :md="12">
              <a-form-item label="书名" required>
                <a-input v-model:value="form.title" placeholder="请输入书名" />
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="12">
              <a-form-item label="作者 username" required>
                <a-input v-model:value="form.author_username" placeholder="作者账号 username" />
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="12">
              <a-form-item label="分类" required>
                <a-select v-model:value="form.category_id" placeholder="请选择">
                  <a-select-option v-for="c in categories" :key="c.id" :value="c.id">{{ c.name }}</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="12">
              <a-form-item label="连载状态">
                <a-select v-model:value="form.status">
                  <a-select-option value="serializing">连载中</a-select-option>
                  <a-select-option value="completed">已完结</a-select-option>
                  <a-select-option value="paused">暂停</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="12">
              <a-form-item label="标签">
                <a-select v-model:value="form.tag_ids" mode="multiple" placeholder="选择标签">
                  <a-select-option v-for="t in tags" :key="t.id" :value="t.id">{{ t.name }}</a-select-option>
                </a-select>
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="6">
              <a-form-item label="VIP 默认付费">
                <a-switch v-model:checked="form.is_vip" :checked-value="1" :un-checked-value="0" />
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="6">
              <a-form-item label="首页推荐">
                <a-switch v-model:checked="form.is_recommended" :checked-value="1" :un-checked-value="0" />
              </a-form-item>
            </a-col>
            <a-col :xs="24" :md="12">
              <a-form-item label="排序权重">
                <a-input-number v-model:value="form.sort_weight" style="width:100%" />
              </a-form-item>
            </a-col>
          </a-row>
        </a-col>
      </a-row>
      <a-form-item label="简介">
        <rich-editor v-model="form.description" placeholder="书籍简介" />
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
