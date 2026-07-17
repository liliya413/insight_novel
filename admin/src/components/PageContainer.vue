<script setup lang="ts">
import { computed } from 'vue';
defineProps<{
  title?: string;
  description?: string;
}>();
</script>

<template>
  <div class="page-container">
    <div v-if="title" class="page-header">
      <div>
        <div class="page-header__title">{{ title }}</div>
        <div v-if="description" class="text-secondary">{{ description }}</div>
      </div>
      <div class="page-header__extra">
        <slot name="extra" />
      </div>
    </div>
    <div class="page-card">
      <slot />
    </div>
  </div>
</template>

<style scoped lang="scss">
@use '@/styles/variables.scss' as *;
.page-container {
  padding: 0;
}
.page-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
  gap: $spacing-sm;
  flex-wrap: wrap;
  &__title {
    font-size: 18px;
    font-weight: 700;
    color: #111827;
  }
}
.page-card {
  background: $color-bg-white;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 6px 24px rgba(15, 23, 42, 0.06);
  border: 1px solid #edf0f5;
  @include respond-below($screen-md) { padding: 16px; }
}
@include respond-below($screen-md) {
  .page-container { padding: 0; }
  .page-header { flex-direction: column; align-items: stretch; }
}
</style>
