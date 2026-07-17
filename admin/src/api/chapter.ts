import request from './request';

// ImportChapter：txt 解析后提交到后端的单个章节。
export interface ImportChapter {
  title: string;
  content: string;
}

export const chapterApi = {
  list: (params: { bookId: number; current?: number; pageSize?: number; keyword?: string }) =>
    request.get<unknown, { list: unknown[]; pagination: { current: number; pageSize: number; total: number } }>('/admin/chapters', { params }),
  detail: (id: number) => request.get<unknown, unknown>(`/admin/chapters/${id}`),
  create: (data: Record<string, unknown>) => request.post<unknown, { id: number }>('/admin/chapters', data),
  update: (id: number, data: Record<string, unknown>) => request.put<unknown, void>(`/admin/chapters/${id}`, data),
  remove: (id: number) => request.delete<unknown, void>(`/admin/chapters/${id}`),
  // batchImport：批量提交 txt 解析出的章节，长篇小说导入时单独放宽请求超时。
  batchImport: (data: {
    book_id: number;
    chapters: ImportChapter[];
    is_free: 0 | 1;
    is_published: 0 | 1;
    start_sort_order?: number;
  }) => request.post<unknown, { count: number }>('/admin/chapters/batch/import', data, { timeout: 120000 }),
  batchPublish: (ids: number[], is_published: 0 | 1) =>
    request.put<unknown, void>('/admin/chapters/batch/status', { ids, is_published }),
};
