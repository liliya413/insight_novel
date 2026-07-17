import { http } from '@/utils/request';

export const bookApi = {
  home: () => http.get<Record<string, unknown>>('/book/home'),
  list: (params: Record<string, unknown>) => http.get<{ list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/book/list', params),
  detail: (id: number) => http.get<Record<string, unknown>>(`/book/${id}`),
  chapters: (id: number) => http.get<unknown[]>(`/book/${id}/chapters`),
  chapter: (id: number, chapterId: number) => http.get<Record<string, unknown>>(`/book/${id}/chapters/${chapterId}`),
  rank: (type?: string) => http.get<unknown[]>('/book/rank', type ? { type } : undefined),
  recommend: () => http.get<unknown[]>('/book/recommend'),
};

export const booklistApi = {
  list: (type?: string) => http.get<unknown[]>('/booklist/list', type ? { type } : undefined),
  detail: (id: number) => http.get<Record<string, unknown>>(`/booklist/${id}`),
};

export const categoryApi = {
  list: () => http.get<unknown[]>('/category/list'),
};

export const tagApi = {
  list: () => http.get<unknown[]>('/tag/list'),
  hot: () => http.get<unknown[]>('/tag/hot'),
};

export const searchApi = {
  search: (q: string, current = 1, pageSize = 20) => http.get<{ list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/search', { q, current, pageSize }),
  hot: () => http.get<string[]>('/search/hot'),
  history: () => http.get<string[]>('/search/history'),
  clearHistory: () => http.del<void>('/search/history'),
};

export const bookshelfApi = {
  list: () => http.get<unknown[]>('/bookshelf'),
  add: (data: { bookId: number; chapterId?: number; progress?: number }) => http.post<void>('/bookshelf', data),
  remove: (bookId: number) => http.del<void>(`/bookshelf/${bookId}`),
  progress: (bookId: number, data: { chapterId: number; progress: number }) =>
    http.put<void>(`/bookshelf/${bookId}/progress`, data),
};

export const favoriteApi = {
  list: () => http.get<unknown[]>('/favorite'),
  add: (bookId: number) => http.post<void>('/favorite', { bookId }),
  remove: (bookId: number) => http.del<void>(`/favorite/${bookId}`),
};

export const readHistoryApi = {
  list: () => http.get<unknown[]>('/read-history'),
  clear: () => http.del<void>('/read-history'),
};

export const downloadApi = {
  list: () => http.get<unknown[]>('/download'),
  add: (bookId: number, chapterIds?: number[]) => http.post<{ count: number }>('/download', { bookId, chapterIds }),
  remove: (id: number) => http.del<void>(`/download/${id}`),
  clear: () => http.del<void>('/download'),
};

export const commentApi = {
  list: (bookId: number, current = 1, pageSize = 20) => http.get<{ list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>(`/comment/book/${bookId}`, { current, pageSize }),
  my: () => http.get<unknown[]>('/comment/my/list'),
  create: (data: { book_id: number; content: string; rating?: number }) => http.post<{ id: number; status: number }>('/comment', data),
  remove: (id: number) => http.del<void>(`/comment/${id}`),
  like: (id: number) => http.put<void>(`/comment/${id}/like`),
};

export const vipApi = {
  plans: () => http.get<unknown[]>('/vip/plans'),
  status: () => http.get<{ isVip: boolean; vipExpireTime: string | null }>('/vip/status'),
  createOrder: (planId: number, payMethod = 'wechat') => http.post<{ orderNo: string; amount: string }>('/vip/order', { planId, payMethod }),
  pay: (orderNo: string, payMethod = 'wechat') => http.post<{
    paid: boolean;
    vipExpireTime?: string;
    mock?: boolean;
    payment?: {
      timeStamp: string;
      nonceStr: string;
      package: string;
      signType: 'MD5';
      paySign: string;
    };
  }>('/vip/pay', { orderNo, payMethod }),
  orderStatus: (orderNo: string) =>
    http.get<{ orderNo: string; status: number; paidAt: string | null; expireAt: string | null }>(`/vip/order/${orderNo}/status`),
  myOrders: () => http.get<unknown[]>('/vip/orders'),
};

export const messageApi = {
  list: (current = 1, pageSize = 20) => http.get<{ list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/message/list', { current, pageSize }),
  unread: () => http.get<{ count: number }>('/message/unread'),
  markRead: (id: number) => http.put<void>(`/message/${id}/read`),
  markAllRead: () => http.put<void>('/message/read-all'),
};

export const authorApi = {
  info: (id: number) => http.get<Record<string, unknown>>(`/author/${id}`),
  books: (id: number) => http.get<unknown[]>(`/author/${id}/books`),
};

export const noticeApi = {
  list: () => http.get<unknown[]>('/notice/list'),
  detail: (id: number) => http.get<Record<string, unknown>>(`/notice/${id}`),
};

export const settingsApi = {
  publicInfo: () => http.get<Record<string, unknown>>('/settings/public'),
};

export const feedbackApi = {
  create: (data: { type?: string; title: string; content: string; contact?: string }) =>
    http.post<{ id: number }>('/feedback', data),
  my: () => http.get<unknown[]>('/feedback/my'),
};
