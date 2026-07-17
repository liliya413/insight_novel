<script setup lang="ts">
import { nextTick, ref } from 'vue';

// props：富文本源码编辑器的输入参数。
const props = defineProps<{ modelValue?: string; placeholder?: string; rows?: number; textareaClass?: string }>();

// emit：编辑器内容更新事件。
const emit = defineEmits<{ (e: 'update:modelValue', value: string): void }>();

// textareaRef：原生文本域引用，用于读取光标位置并插入富文本标签。
const textareaRef = ref<HTMLTextAreaElement | null>(null);

// handleInput：同步文本域输入内容到父组件。
function handleInput(event: Event): void {
  emit('update:modelValue', (event.target as HTMLTextAreaElement).value);
}

// updateTextareaSelection：插入标签后恢复光标选择范围。
async function updateTextareaSelection(start: number, end: number): Promise<void> {
  await nextTick();
  textareaRef.value?.focus();
  textareaRef.value?.setSelectionRange(start, end);
}

// insertSnippet：在当前光标处插入富文本标签片段。
function insertSnippet(before: string, after = ''): void {
  const textarea = textareaRef.value;
  const value = props.modelValue || '';
  const start = textarea?.selectionStart ?? value.length;
  const end = textarea?.selectionEnd ?? value.length;
  const selected = value.slice(start, end);
  const nextValue = `${value.slice(0, start)}${before}${selected}${after}${value.slice(end)}`;
  emit('update:modelValue', nextValue);
  void updateTextareaSelection(start + before.length, start + before.length + selected.length);
}

// toolbarItems：编辑器工具栏按钮配置。
const toolbarItems = [
  { label: 'B', title: '加粗', before: '<strong>', after: '</strong>' },
  { label: 'I', title: '斜体', before: '<em>', after: '</em>' },
  { label: 'H2', title: '二级标题', before: '<h2>', after: '</h2>' },
  { label: 'P', title: '段落', before: '<p>', after: '</p>' },
  { label: 'BR', title: '换行', before: '<br />', after: '' },
];
</script>

<template>
  <div class="rich-editor">
    <div class="rich-editor__toolbar">
      <a-button
        v-for="item in toolbarItems"
        :key="item.title"
        size="small"
        :title="item.title"
        @click="insertSnippet(item.before, item.after)"
      >
        {{ item.label }}
      </a-button>
    </div>
    <textarea
      ref="textareaRef"
      class="rich-editor__textarea"
      :class="textareaClass"
      :value="modelValue"
      :placeholder="placeholder || '请输入内容，支持 HTML 富文本标签'"
      :rows="rows || 8"
      @input="handleInput"
    />
  </div>
</template>

<style scoped>
.rich-editor {
  border: 1px solid #d9d9d9;
  border-radius: 6px;
  background: #fff;
  overflow: hidden;
}

.rich-editor:focus-within {
  border-color: #4096ff;
  box-shadow: 0 0 0 2px rgba(5, 145, 255, 0.1);
}

.rich-editor__toolbar {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px;
  border-bottom: 1px solid #edf0f5;
  background: #fafafa;
}

.rich-editor__textarea {
  width: 100%;
  min-height: 180px;
  padding: 10px 12px;
  border: 0;
  outline: 0;
  resize: vertical;
  line-height: 1.7;
  font-size: 14px;
  color: #111827;
  font-family: inherit;
}
</style>
