<script setup lang="ts">
import { computed, ref, watch } from 'vue';
import { PlusOutlined, LoadingOutlined } from '@ant-design/icons-vue';
import { message } from 'ant-design-vue';
import { getToken } from '@/utils/auth';

// UploadFileItem：图片上传组件内部维护的 AntD 文件列表项。
interface UploadFileItem {
  uid: string;
  name: string;
  status?: string;
  url?: string;
  response?: { data?: { url: string }; code: number; message: string };
  error?: { message?: string };
}

const props = defineProps<{
  modelValue?: string;
  action?: string;
  scene?: 'avatar' | 'novelCover' | 'banner' | 'icons' | 'logo' | 'image';
  maxSize?: number;
  preview?: boolean;
}>();

const emit = defineEmits<{
  (e: 'update:modelValue', v: string): void;
  (e: 'change', v: string): void;
}>();

// action：图片上传接口地址。
const action = computed(() => props.action || '/api/admin/upload/image');
// data：上传时附带的业务场景参数。
const data = computed(() => ({ scene: props.scene || 'image' }));
// maxSize：允许上传的最大图片大小，单位 MB。
const maxSize = computed(() => props.maxSize || 5);
// headers：上传请求头，携带后台登录令牌。
const headers = computed(() => ({ Authorization: `Bearer ${getToken()}` }));
// loading：上传组件占位加载状态。
const loading = ref(false);
// previewVisible：AntD Image 预览弹窗显示状态。
const previewVisible = ref(false);
// fileList：AntD Upload 受控图片列表，需要同步上传中、完成、删除等状态。
const fileList = ref<UploadFileItem[]>([]);
// uploadFileList：仅在开启预览列表时才受控，否则交给 Upload 自己维护状态。
const uploadFileList = computed(() => (props.preview ? fileList.value : undefined));
// showUploadList：上传列表能力配置，开启框架自带预览和删除，不显示下载。
const showUploadList = computed(() => (
  props.preview
    ? { showPreviewIcon: true, showRemoveIcon: true, showDownloadIcon: false }
    : false
));

// syncFileListFromValue：根据 v-model 的图片地址同步上传列表。
function syncFileListFromValue(url?: string) {
  if (url) {
    fileList.value = [{ uid: '-1', name: 'image', status: 'done', url }];
    return;
  }
  fileList.value = [];
}

watch(
  () => props.modelValue,
  (url) => {
    syncFileListFromValue(url);
  },
  { immediate: true }
);

// beforeUpload：上传前校验图片类型和大小。
function beforeUpload(file: File): boolean {
  const ok = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'].includes(file.type);
  if (!ok) {
    message.error('仅支持 JPG/PNG/WEBP/GIF');
    return false;
  }
  if (file.size > maxSize.value * 1024 * 1024) {
    message.error(`图片不能超过 ${maxSize.value}MB`);
    return false;
  }
  return true;
}

// handleChange：上传完成后同步图片地址到 v-model。
function handleChange(info: { file: UploadFileItem; fileList: UploadFileItem[] }) {
  fileList.value = props.preview ? info.fileList.slice(-1) : [];
  loading.value = info.file.status === 'uploading';
  if (info.file.status === 'done') {
    loading.value = false;
    const res = info.file.response;
    if (res?.code === 200 && res.data?.url) {
      emit('update:modelValue', res.data.url);
      emit('change', res.data.url);
      message.success('上传成功');
    } else {
      message.error(res?.message || '上传失败');
    }
  } else if (info.file.status === 'error') {
    loading.value = false;
    message.error(info.file.response?.message || info.file.error?.message || '上传失败');
  }
}

// handlePreview：拦截 Upload 默认预览行为，改为打开 AntD Image 预览弹窗。
function handlePreview() {
  if (props.modelValue) {
    previewVisible.value = true;
  }
}

// handlePreviewVisibleChange：同步 AntD Image 预览弹窗显示状态。
function handlePreviewVisibleChange(visible: boolean) {
  previewVisible.value = visible;
}

// handleRemove：使用框架上传列表删除图片时清空 v-model。
function handleRemove() {
  fileList.value = [];
  loading.value = false;
  emit('update:modelValue', '');
  emit('change', '');
  return true;
}
</script>

<template>
  <a-upload
    :action="action"
    :headers="headers"
    :data="data"
    :file-list="uploadFileList"
    :max-count="1"
    name="file"
    list-type="picture-card"
    :show-upload-list="showUploadList"
    :before-upload="beforeUpload"
    @change="handleChange"
    @preview="handlePreview"
    @remove="handleRemove"
  >
    <template v-if="!preview || !modelValue">
      <div v-if="modelValue" class="upload-preview-wrap">
        <img :src="modelValue" alt="cover" class="upload-preview" />
      </div>
      <div v-else>
        <loading-outlined v-if="loading" />
        <plus-outlined v-else />
        <div class="ant-upload-text">上传</div>
      </div>
    </template>
  </a-upload>
  <div v-if="preview && modelValue" class="upload-hidden-preview">
    <a-image
      :src="modelValue"
      :preview="{ visible: previewVisible, onVisibleChange: handlePreviewVisibleChange }"
    />
  </div>
</template>

<style scoped>
.upload-preview-wrap {
  height: 100%;
  width: 100%;
}

.upload-preview {
  border-radius: 4px;
  height: 100%;
  object-fit: cover;
  width: 100%;
}

.upload-hidden-preview {
  display: none;
}
</style>
