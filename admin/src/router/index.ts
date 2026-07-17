import { createRouter, createWebHashHistory, RouteRecordRaw } from 'vue-router';
import { message } from 'ant-design-vue';
import { useUserStore } from '@/store/user';
import { businessRoutes } from './modules/business';

const routes: RouteRecordRaw[] = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/index.vue'),
    meta: { title: '登录', requiresAuth: false },
  },
  {
    path: '/',
    component: () => import('@/layouts/AdminLayout.vue'),
    redirect: '/dashboard',
    meta: { requiresAuth: true },
    children: businessRoutes,
  },
  {
    path: '/:pathMatch(.*)*',
    name: 'NotFound',
    component: () => import('@/views/login/index.vue'),
    meta: { hideInMenu: true, requiresAuth: false },
  },
];

const router = createRouter({
  history: createWebHashHistory(),
  routes,
});

router.beforeEach(async (to) => {
  const userStore = useUserStore();
  document.title = (to.meta.title ? `${to.meta.title} - ` : '') + '星见小说后台';
  if (to.meta.requiresAuth === false) return true;
  if (!userStore.token) return '/login';
  if (!userStore.adminInfo) {
    try {
      await userStore.fetchInfo();
    } catch {
      return '/login';
    }
  }
  if (to.meta.role === 'super' && userStore.adminInfo?.role !== 'super') {
    message.error('需要超级管理员权限');
    return '/dashboard';
  }
  return true;
});

export default router;
