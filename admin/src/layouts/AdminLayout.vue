<script setup lang="ts">
import { computed, onMounted, onUnmounted, ref, watch } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { storeToRefs } from 'pinia';
import { Modal } from 'ant-design-vue';
import {
  AppstoreOutlined,
  BookOutlined,
  BarsOutlined,
  CaretDownOutlined,
  CrownOutlined,
  DashboardOutlined,
  EditOutlined,
  FileSearchOutlined,
  FileTextOutlined,
  LineChartOutlined,
  LogoutOutlined,
  MenuFoldOutlined,
  MenuUnfoldOutlined,
  MessageOutlined,
  NotificationOutlined,
  PictureOutlined,
  SettingOutlined,
  ShoppingOutlined,
  TagsOutlined,
  TeamOutlined,
  UserOutlined,
} from '@ant-design/icons-vue';
import brandLogo from '@/assets/logo222.png';
import { useAppStore } from '@/store/app';
import { useUserStore } from '@/store/user';
import { businessRoutes } from '@/router/modules/business';

// router：页面跳转控制器。
const router = useRouter();
// route：当前路由对象，用于面包屑和菜单高亮。
const route = useRoute();
// appStore：应用级状态，保存侧边栏和设备信息。
const appStore = useAppStore();
// userStore：当前管理员信息和退出登录能力。
const userStore = useUserStore();
// sidebarCollapsed 和 device：侧边栏折叠状态与设备类型。
const { sidebarCollapsed, device } = storeToRefs(appStore);

// iconMap：路由 meta.icon 到 Ant Design 图标组件的映射表。
const iconMap = {
  AppstoreOutlined,
  BookOutlined,
  BarsOutlined,
  CrownOutlined,
  DashboardOutlined,
  EditOutlined,
  FileSearchOutlined,
  FileTextOutlined,
  LineChartOutlined,
  MessageOutlined,
  NotificationOutlined,
  PictureOutlined,
  SettingOutlined,
  ShoppingOutlined,
  TagsOutlined,
  TeamOutlined,
  UserOutlined,
} as const;

type IconName = keyof typeof iconMap;

// MenuItem：侧边栏菜单项结构。
interface MenuItem {
  key: string;
  label: string;
  icon?: IconName;
  children?: MenuItem[];
  role?: 'super' | 'normal';
}

// buildMenu：根据业务路由动态生成侧边栏菜单，并过滤角色权限。
function buildMenu(): MenuItem[] {
  const items: MenuItem[] = [];
  for (const currentRoute of businessRoutes) {
    const meta = currentRoute.meta as Record<string, unknown>;
    if (meta?.hideInMenu) continue;

    const role = meta?.role as 'super' | 'normal' | undefined;
    if (role === 'super' && userStore.adminInfo?.role !== 'super') continue;

    if (currentRoute.children?.length) {
      const childItems: MenuItem[] = [];
      for (const childRoute of currentRoute.children) {
        const childMeta = childRoute.meta as Record<string, unknown>;
        if (childMeta?.hideInMenu) continue;

        const childRole = childMeta?.role as 'super' | 'normal' | undefined;
        if (childRole === 'super' && userStore.adminInfo?.role !== 'super') continue;

        childItems.push({
          key: `/${currentRoute.path}/${childRoute.path}`,
          label: String(childMeta.title || ''),
          icon: childMeta.icon as IconName | undefined,
        });
      }

      if (!childItems.length) continue;
      if (childItems.length === 1) {
        items.push({
          ...childItems[0],
          icon: (meta.icon as IconName | undefined) || childItems[0].icon,
        });
        continue;
      }

      items.push({
        key: `/${currentRoute.path}`,
        label: String(meta.title || ''),
        icon: meta.icon as IconName | undefined,
        children: childItems,
      });
      continue;
    }

    items.push({
      key: `/${currentRoute.path}`,
      label: String(meta.title || ''),
      icon: meta.icon as IconName | undefined,
    });
  }
  return items;
}

// menus：侧边栏菜单列表。
const menus = computed(() => buildMenu());
// selectedKeys：当前选中的菜单项 key。
const selectedKeys = ref<string[]>([]);
// openKeys：当前展开的父级菜单 key。
const openKeys = ref<string[]>([]);

watch(
  () => route.path,
  (path) => {
    const active = (route.meta?.activeMenu as string) || path;
    selectedKeys.value = [active];
    const segments = active.split('/').filter(Boolean);
    if (segments.length >= 2) openKeys.value = [`/${segments[0]}`];
  },
  { immediate: true }
);

// onMenuClick：点击菜单后执行路由跳转，移动端自动收起侧边栏。
function onMenuClick({ key }: { key: string }): void {
  if (key !== route.path) router.push(key);
  if (device.value === 'mobile') sidebarCollapsed.value = true;
}

// detectDevice：根据窗口宽度判断当前设备类型。
function detectDevice(): void {
  const width = window.innerWidth;
  if (width >= 1200) appStore.setDevice('desktop');
  else if (width >= 768) appStore.setDevice('tablet');
  else appStore.setDevice('mobile');
}

// resizeTimer：窗口 resize 防抖计时器。
let resizeTimer: number | null = null;

// onResize：窗口变化时重新判断设备类型。
function onResize(): void {
  if (resizeTimer) window.clearTimeout(resizeTimer);
  resizeTimer = window.setTimeout(detectDevice, 200);
}

onMounted(() => {
  detectDevice();
  window.addEventListener('resize', onResize);
});

onUnmounted(() => {
  window.removeEventListener('resize', onResize);
});

// handleLogout：退出登录并返回登录页。
function handleLogout(): void {
  Modal.confirm({
    title: '确认退出登录？',
    onOk: async () => {
      await userStore.logout();
      router.replace('/login');
    },
  });
}

// handleUserMenuClick：处理右上角用户菜单点击事件。
function handleUserMenuClick(info: { key: string }): void {
  if (info.key === 'profile') router.push('/profile');
  if (info.key === 'logout') handleLogout();
}

// breadcrumb：顶部面包屑数据。
const breadcrumb = computed(() => {
  const items: Array<{ title: string; path?: string }> = [{ title: '首页', path: '/dashboard' }];
  if (route.meta?.title && route.path !== '/dashboard') {
    items.push({ title: String(route.meta.title) });
  }
  return items;
});
</script>

<template>
  <a-layout class="admin-layout">
    <a-layout-sider
      v-model:collapsed="sidebarCollapsed"
      collapsible
      :trigger="null"
      class="admin-layout__sider"
      :width="240"
      :collapsed-width="device === 'mobile' ? 0 : 72"
    >
      <div class="admin-layout__logo">
        <!-- brandLogo：后台侧边栏品牌图标。 -->
        <img class="logo-image" :src="brandLogo" alt="星见小说后台" />
        <span v-show="!sidebarCollapsed" class="logo-text">星见小说</span>
      </div>

      <a-menu
        mode="inline"
        v-model:selected-keys="selectedKeys"
        v-model:open-keys="openKeys"
        @click="onMenuClick"
      >
        <template v-for="item in menus" :key="item.key">
          <a-sub-menu v-if="item.children?.length" :key="item.key">
            <template #title>
              <component :is="iconMap[item.icon as IconName]" v-if="item.icon" />
              <span>{{ item.label }}</span>
            </template>
            <a-menu-item v-for="child in item.children" :key="child.key">
              <component :is="iconMap[child.icon as IconName]" v-if="child.icon" />
              <span>{{ child.label }}</span>
            </a-menu-item>
          </a-sub-menu>
          <a-menu-item v-else :key="item.key">
            <component :is="iconMap[item.icon as IconName]" v-if="item.icon" />
            <span>{{ item.label }}</span>
          </a-menu-item>
        </template>
      </a-menu>
    </a-layout-sider>

    <a-layout class="admin-layout__main">
      <a-layout-header class="admin-layout__header">
        <div class="header-left">
          <a-button type="text" class="trigger" @click="appStore.toggleSidebar()">
            <menu-unfold-outlined v-if="sidebarCollapsed" />
            <menu-fold-outlined v-else />
          </a-button>
          <a-breadcrumb class="header-breadcrumb">
            <a-breadcrumb-item v-for="item in breadcrumb" :key="item.title">
              <router-link v-if="item.path" :to="item.path">{{ item.title }}</router-link>
              <span v-else>{{ item.title }}</span>
            </a-breadcrumb-item>
          </a-breadcrumb>
        </div>

        <div class="admin-layout__user">
          <a-dropdown>
            <span class="user-trigger">
              <a-avatar :src="userStore.adminInfo?.avatar || undefined">
                <template #icon><user-outlined /></template>
              </a-avatar>
              <span class="user-name hide-mobile">
                {{ userStore.adminInfo?.nickname || userStore.adminInfo?.username || '管理员' }}
              </span>
              <caret-down-outlined />
            </span>
            <template #overlay>
              <a-menu @click="handleUserMenuClick">
                <a-menu-item key="profile"><user-outlined /> 个人中心</a-menu-item>
                <a-menu-divider />
                <a-menu-item key="logout"><logout-outlined /> 退出登录</a-menu-item>
              </a-menu>
            </template>
          </a-dropdown>
        </div>
      </a-layout-header>

      <a-layout-content class="admin-layout__content">
        <router-view v-slot="{ Component }">
          <transition name="fade-fast" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </a-layout-content>
    </a-layout>
  </a-layout>
</template>

<style scoped lang="scss">
@use '@/styles/variables.scss' as *;

.admin-layout {
  height: 100vh;
  background: #f5f7fb;
}

.admin-layout__sider {
  background: #fff;
  border-right: 1px solid #edf0f5;
  height: 100vh;
  position: fixed;
  left: 0;
  top: 0;
  bottom: 0;
  z-index: 100;
}

.admin-layout__logo {
  height: 60px;
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 0 18px;
  border-bottom: 1px solid #edf0f5;
}

.logo-image {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  object-fit: cover;
  flex-shrink: 0;
}

.logo-text {
  font-size: 16px;
  font-weight: 700;
  color: #111827;
  white-space: nowrap;
}

.admin-layout__main {
  margin-left: 240px;
  min-height: 100vh;
}

.admin-layout__sider.ant-layout-sider-collapsed + .admin-layout__main {
  margin-left: 72px;
}

.admin-layout__header {
  height: 60px;
  line-height: 60px;
  background: #fff;
  border-bottom: 1px solid #edf0f5;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 12px;
  min-width: 0;
  flex: 1;
}

.header-breadcrumb {
  min-width: 0;
  white-space: nowrap;
}

.trigger {
  font-size: 18px;
  padding: 0 8px;
}

.admin-layout__user .user-trigger {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
}

.user-name {
  font-size: 14px;
  color: $color-text;
}

.admin-layout__content {
  padding: 16px;
  background: #f5f7fb;
  min-height: calc(100vh - 60px);
}

.fade-fast-enter-active,
.fade-fast-leave-active {
  transition: opacity 0.15s;
}

.fade-fast-enter-from,
.fade-fast-leave-to {
  opacity: 0;
}

@include respond-below($screen-md) {
  .admin-layout__main {
    margin-left: 0 !important;
  }

  .admin-layout__sider {
    box-shadow: 2px 0 8px rgba(0, 0, 0, 0.08);
  }

  .hide-mobile {
    display: none !important;
  }
}
</style>
