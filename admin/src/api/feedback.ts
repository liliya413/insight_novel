import request from './request';

// FeedbackStatus：后台反馈处理状态类型。
export type FeedbackStatus = 'pending' | 'processing' | 'resolved' | 'closed';

// FeedbackItem：反馈列表展示项结构。
export interface FeedbackItem {
  id: number;
  user_id: number | null;
  type: string;
  title: string;
  content: string;
  contact: string | null;
  status: FeedbackStatus;
  reply: string | null;
  user_nickname: string | null;
  user_phone: string | null;
  handler_username: string | null;
  handled_at: string | null;
  created_at: string;
  updated_at: string;
}

// feedbackApi：后台反馈管理接口。
export const feedbackApi = {
  // list：分页读取用户反馈列表。
  list: (params: Record<string, unknown>) =>
    request.get<unknown, { list: FeedbackItem[]; pagination: { current: number; pageSize: number; total: number } }>(
      '/admin/feedbacks',
      { params }
    ),
  // updateStatus：处理反馈状态和回复内容。
  updateStatus: (id: number, data: { status: FeedbackStatus; reply?: string }) =>
    request.put<unknown, void>(`/admin/feedbacks/${id}/status`, data),
  // remove：删除指定反馈。
  remove: (id: number) => request.delete<unknown, void>(`/admin/feedbacks/${id}`),
};
