import { defineStore } from 'pinia';
import { ref } from 'vue';

export type Device = 'desktop' | 'tablet' | 'mobile';

export const useAppStore = defineStore('app', () => {
  const sidebarCollapsed = ref<boolean>(false);
  const device = ref<Device>('desktop');

  function toggleSidebar(): void {
    sidebarCollapsed.value = !sidebarCollapsed.value;
  }

  function setDevice(d: Device): void {
    device.value = d;
    if (d === 'tablet') sidebarCollapsed.value = true;
    if (d === 'mobile') sidebarCollapsed.value = true;
  }

  return { sidebarCollapsed, device, toggleSidebar, setDevice };
});
