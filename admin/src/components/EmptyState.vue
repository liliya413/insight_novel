<script setup lang="ts">
defineProps<{
  title?: string;
  description?: string;
}>();
</script>

<template>
  <div class="empty-state">
    <a-empty :description="description || title || '暂无数据'" />
    <slot />
  </div>
</template>

<style scoped>
.empty-state { padding: 48px 0; text-align: center; }
</style>
