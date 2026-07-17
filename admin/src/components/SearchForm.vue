<script setup lang="ts">
defineProps<{
  loading?: boolean;
}>();
defineEmits<{
  (e: 'search'): void;
  (e: 'reset'): void;
}>();
</script>

<template>
  <a-form layout="inline" class="search-form" @submit.prevent="$emit('search')">
    <slot />
    <a-form-item class="search-actions">
      <a-button type="primary" html-type="submit" :loading="loading">搜索</a-button>
      <a-button class="ml-sm" @click="$emit('reset')">重置</a-button>
    </a-form-item>
  </a-form>
</template>

<style scoped lang="scss">
@use '@/styles/variables.scss' as *;
.search-form {
  display: flex; flex-wrap: wrap; gap: $spacing-sm; margin-bottom: $spacing-base;
}
.search-actions :deep(.ant-btn) { margin-right: $spacing-xs; }
.ml-sm { margin-left: $spacing-xs; }
</style>
