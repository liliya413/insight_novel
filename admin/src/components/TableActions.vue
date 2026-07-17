<script setup lang="ts">
import { computed } from 'vue';
import type { VNode } from 'vue';

interface Action {
  label: string;
  type?: 'primary' | 'danger' | 'default' | 'link' | 'text';
  disabled?: boolean;
  hidden?: boolean;
  onClick: () => void;
}

const props = defineProps<{ actions: Action[] }>();
const visibleActions = computed(() => props.actions.filter((a) => !a.hidden));
</script>

<template>
  <a-space :size="0" wrap>
    <template v-for="(a, idx) in visibleActions" :key="idx">
      <a-divider v-if="idx > 0" type="vertical" />
      <a-button
        size="small"
        :type="a.type || 'link'"
        :danger="a.type === 'danger'"
        :disabled="a.disabled"
        @click="a.onClick"
      >
        {{ a.label }}
      </a-button>
    </template>
  </a-space>
</template>
