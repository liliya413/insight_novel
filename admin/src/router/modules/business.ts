import type { RouteRecordRaw } from 'vue-router';

// dashboardRoutes：数据概览与报表路由。
const dashboardRoutes: RouteRecordRaw[] = [
  {
    path: 'dashboard',
    name: 'Dashboard',
    component: () => import('@/views/dashboard/index.vue'),
    meta: { title: '数据概览', icon: 'DashboardOutlined', requiresAuth: true },
  },
  {
    path: 'report',
    name: 'Report',
    component: () => import('@/views/report/index.vue'),
    meta: { title: '数据报表', icon: 'LineChartOutlined', requiresAuth: true },
  },
];

// contentRoutes：内容管理相关路由。
const contentRoutes: RouteRecordRaw[] = [
  {
    path: 'book',
    name: 'BookGroup',
    redirect: '/book/list',
    meta: { title: '内容管理', icon: 'BookOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'BookList',
        component: () => import('@/views/book/list.vue'),
        meta: { title: '小说管理', icon: 'BookOutlined' },
      },
      {
        path: 'edit/:id?',
        name: 'BookEdit',
        component: () => import('@/views/book/edit.vue'),
        meta: { title: '小说编辑', hideInMenu: true, activeMenu: '/book/list' },
      },
    ],
  },
  {
    path: 'chapter',
    name: 'ChapterGroup',
    redirect: '/chapter/list',
    meta: { title: '章节管理', icon: 'FileTextOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'ChapterList',
        component: () => import('@/views/chapter/list.vue'),
        meta: { title: '章节列表', icon: 'FileTextOutlined' },
      },
      {
        path: 'edit/:id?',
        name: 'ChapterEdit',
        component: () => import('@/views/chapter/edit.vue'),
        meta: { title: '章节编辑', hideInMenu: true, activeMenu: '/chapter/list' },
      },
    ],
  },
  {
    path: 'category',
    name: 'CategoryGroup',
    redirect: '/category/list',
    meta: { title: '分类管理', icon: 'AppstoreOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'CategoryList',
        component: () => import('@/views/category/list.vue'),
        meta: { title: '分类列表', icon: 'AppstoreOutlined' },
      },
    ],
  },
  {
    path: 'tag',
    name: 'TagGroup',
    redirect: '/tag/list',
    meta: { title: '标签管理', icon: 'TagsOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'TagList',
        component: () => import('@/views/tag/list.vue'),
        meta: { title: '标签列表', icon: 'TagsOutlined' },
      },
    ],
  },
  {
    path: 'booklist',
    name: 'BooklistGroup',
    redirect: '/booklist/list',
    meta: { title: '书单管理', icon: 'BarsOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'BooklistList',
        component: () => import('@/views/booklist/list.vue'),
        meta: { title: '书单列表', icon: 'BarsOutlined' },
      },
    ],
  },
];

// userRoutes：用户与作者路由。
const userRoutes: RouteRecordRaw[] = [
  {
    path: 'user',
    name: 'UserGroup',
    redirect: '/user/list',
    meta: { title: '用户中心', icon: 'UserOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'UserList',
        component: () => import('@/views/user/list.vue'),
        meta: { title: '用户管理', icon: 'UserOutlined' },
      },
      {
        path: 'detail/:id',
        name: 'UserDetail',
        component: () => import('@/views/user/detail.vue'),
        meta: { title: '用户详情', hideInMenu: true, activeMenu: '/user/list' },
      },
    ],
  },
  {
    path: 'author',
    name: 'AuthorGroup',
    redirect: '/author/list',
    meta: { title: '作者管理', icon: 'EditOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'AuthorList',
        component: () => import('@/views/author/list.vue'),
        meta: { title: '作者列表', icon: 'EditOutlined' },
      },
    ],
  },
];

// orderRoutes：订单与会员路由。
const orderRoutes: RouteRecordRaw[] = [
  {
    path: 'order',
    name: 'OrderGroup',
    redirect: '/order/list',
    meta: { title: '订单中心', icon: 'ShoppingOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'OrderList',
        component: () => import('@/views/order/list.vue'),
        meta: { title: '订单管理', icon: 'ShoppingOutlined' },
      },
      {
        path: 'detail/:id',
        name: 'OrderDetail',
        component: () => import('@/views/order/detail.vue'),
        meta: { title: '订单详情', hideInMenu: true, activeMenu: '/order/list' },
      },
    ],
  },
  {
    path: 'vip',
    name: 'VipGroup',
    redirect: '/vip/plans',
    meta: { title: 'VIP 套餐', icon: 'CrownOutlined', requiresAuth: true },
    children: [
      {
        path: 'plans',
        name: 'VipPlans',
        component: () => import('@/views/vip/plans.vue'),
        meta: { title: 'VIP 套餐', icon: 'CrownOutlined' },
      },
    ],
  },
];

// interactionRoutes：评论与公告路由。
const interactionRoutes: RouteRecordRaw[] = [
  {
    path: 'comment',
    name: 'CommentGroup',
    redirect: '/comment/list',
    meta: { title: '评论管理', icon: 'MessageOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'CommentList',
        component: () => import('@/views/comment/list.vue'),
        meta: { title: '评论列表', icon: 'MessageOutlined' },
      },
    ],
  },
  {
    path: 'notice',
    name: 'NoticeGroup',
    redirect: '/notice/list',
    meta: { title: '公告管理', icon: 'NotificationOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'NoticeList',
        component: () => import('@/views/notice/list.vue'),
        meta: { title: '公告列表', icon: 'NotificationOutlined' },
      },
    ],
  },
  {
    path: 'feedback',
    name: 'FeedbackGroup',
    redirect: '/feedback/list',
    meta: { title: '反馈管理', icon: 'MessageOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'FeedbackList',
        component: () => import('@/views/feedback/list.vue'),
        meta: { title: '反馈列表', icon: 'MessageOutlined' },
      },
    ],
  },
];

// resourceRoutes：资源位管理路由。
const resourceRoutes: RouteRecordRaw[] = [
  {
    path: 'banner',
    name: 'BannerGroup',
    redirect: '/banner/list',
    meta: { title: '轮播图管理', icon: 'PictureOutlined', requiresAuth: true },
    children: [
      {
        path: 'list',
        name: 'BannerList',
        component: () => import('@/views/banner/list.vue'),
        meta: { title: '轮播图列表', icon: 'PictureOutlined' },
      },
    ],
  },
  {
    path: 'home-config',
    name: 'HomeConfig',
    component: () => import('@/views/home-config/index.vue'),
    meta: { title: '频道配置', icon: 'SettingOutlined', requiresAuth: true },
  },
];

// systemRoutes：系统管理路由。
const systemRoutes: RouteRecordRaw[] = [
  {
    path: 'admin',
    name: 'AdminGroup',
    redirect: '/admin/list',
    meta: { title: '管理员管理', icon: 'TeamOutlined', requiresAuth: true, role: 'super' },
    children: [
      {
        path: 'list',
        name: 'AdminList',
        component: () => import('@/views/admin/list.vue'),
        meta: { title: '管理员列表', icon: 'TeamOutlined', role: 'super' },
      },
      {
        path: 'log',
        name: 'AdminLog',
        component: () => import('@/views/admin/log.vue'),
        meta: { title: '操作日志', icon: 'FileSearchOutlined', role: 'super' },
      },
    ],
  },
  {
    path: 'settings',
    name: 'Settings',
    component: () => import('@/views/settings/index.vue'),
    meta: { title: '系统设置', icon: 'SettingOutlined', requiresAuth: true },
  },
  {
    path: 'profile',
    name: 'Profile',
    component: () => import('@/views/profile/index.vue'),
    meta: { title: '个人中心', icon: 'UserOutlined', requiresAuth: true, hideInMenu: true },
  },
];

// businessRoutes：业务模块路由集合。
export const businessRoutes: RouteRecordRaw[] = [
  ...dashboardRoutes,
  ...contentRoutes,
  ...userRoutes,
  ...orderRoutes,
  ...interactionRoutes,
  ...resourceRoutes,
  ...systemRoutes,
];
