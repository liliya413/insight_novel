import request from './request';

// homeConfigApi：首页推荐位管理接口。
export const homeConfigApi = {
  list: () => request.get<unknown, unknown[]>('/admin/home-config'),
  update: (items: Array<Record<string, unknown>>) => request.put<unknown, void>('/admin/home-config', { items }),
};
