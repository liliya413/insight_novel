import { defineStore } from 'pinia';
import { computed } from 'vue';
import { useUserStore } from './user';

export const usePermissionStore = defineStore('permission', () => {
  const userStore = useUserStore();

  const role = computed<'super' | 'normal' | null>(() => userStore.adminInfo?.role ?? null);

  function canAccess(requireRole?: 'super' | 'normal'): boolean {
    if (!role.value) return false;
    if (!requireRole) return true;
    if (requireRole === 'super') return role.value === 'super';
    return true;
  }

  return { role, canAccess };
});
