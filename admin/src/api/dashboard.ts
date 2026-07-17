import request from './request';

export const dashboardApi = {
  stats: () => request.get<unknown, Record<string, number>>('/admin/dashboard/stats'),
  trend: () => request.get<unknown, Array<{ date: string; count: number }>>('/admin/dashboard/trend'),
  categoryStats: () => request.get<unknown, Array<{ id: number; name: string; book_count: number }>>('/admin/dashboard/category-stats'),
  hotBooks: () => request.get<unknown, unknown[]>('/admin/dashboard/hot-books'),
  latestUsers: () => request.get<unknown, unknown[]>('/admin/dashboard/latest-users'),
  incomeTrend: () => request.get<unknown, Array<{ month: string; amount: number }>>('/admin/dashboard/income-trend'),
  userGrowth: () => request.get<unknown, Array<{ date: string; count: number }>>('/admin/dashboard/user-growth'),
  pendingSummary: () => request.get<unknown, Record<string, number>>('/admin/dashboard/pending-summary'),
};
