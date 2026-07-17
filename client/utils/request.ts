import { getToken, clearToken } from './auth';

// ApiResponse：后端统一返回结构。
interface ApiResponse<T = unknown> {
  code: number;
  message: string;
  data: T;
}

// RequestError：请求失败时抛出的业务错误对象。
export interface RequestError extends Error {
  silent?: boolean;
  errMsg?: string;
}

// LOCAL_DEV_API_BASE_URL：非 H5 端未配置环境变量时默认连接的线上后端接口地址。
const LOCAL_DEV_API_BASE_URL = 'https://novel.code-direct.top/api';

// API_BASE_URL：小程序端接口基础地址，H5 走本地代理，其它端优先使用环境变量并兜底到线上接口。
export const API_BASE_URL = (() => {
  // #ifdef H5
  return '/api';
  // #endif
  // #ifndef H5
  return import.meta.env.VITE_API_BASE_URL || LOCAL_DEV_API_BASE_URL;
  // #endif
})();

// REQUEST_TIMEOUT：请求超时时间，适当放大以减少弱网或后端冷启动造成的误判。
const REQUEST_TIMEOUT = 20000;

// RequestOptions：请求入参，兼容 uni.request 的常用字段。
export interface RequestOptions extends Partial<UniApp.RequestOptions> {
  url: string;
  showError?: boolean;
}

// UploadOptions：文件上传入参，统一补齐 token、超时和错误处理。
export interface UploadOptions {
  url: string;
  filePath: string;
  name?: string;
  formData?: Record<string, unknown>;
  showError?: boolean;
}

// createRequestError：把 uni.request/uni.uploadFile 的失败信息转换成业务可识别的错误对象。
function createRequestError(errMsg = 'request failed'): RequestError {
  const isTimeout = errMsg.includes('timeout');
  const error = new Error(isTimeout ? '请求超时，请检查后端服务' : '网络异常，请检查接口地址') as RequestError;
  error.errMsg = errMsg;
  error.silent = true;
  return error;
}

// handleUnauthorized：统一处理登录失效，清理本地登录态并跳转登录页。
function handleUnauthorized(): Error {
  clearToken();
  uni.showToast({ title: '请先登录', icon: 'none' });
  uni.navigateTo({ url: '/subpkg_user/login/index' });
  return new Error('未登录');
}

// resolveApiBody：解析后端统一响应结构，兼容直接返回原始数据的接口。
function resolveApiBody<T>(body: ApiResponse<T> | T, showError: boolean, tag: string, cost: number): T {
  if (body && typeof body === 'object' && 'code' in body) {
    const apiBody = body as ApiResponse<T>;
    if (apiBody.code === 200) {
      return apiBody.data;
    }
    console.warn(`${tag} biz-error ${apiBody.code} ${cost}ms`, apiBody.message);
    if (showError) uni.showToast({ title: apiBody.message, icon: 'none' });
    throw new Error(apiBody.message);
  }

  return body as T;
}

// request：统一请求封装，负责 token 注入、超时控制和日志输出。
export function request<T = unknown>(options: RequestOptions): Promise<T> {
  const token = getToken();
  const showError = options.showError !== false;
  const startAt = Date.now();
  const requestUrl = API_BASE_URL + options.url;
  const requestMethod = (options.method || 'GET').toUpperCase();
  const requestTag = `[request] ${requestMethod} ${requestUrl}`;

  console.info(`${requestTag} start`);

  return new Promise((resolve, reject) => {
    uni.request({
      url: requestUrl,
      method: requestMethod as UniApp.RequestOptions['method'],
      data: options.data,
      timeout: REQUEST_TIMEOUT,
      header: {
        'Content-Type': 'application/json',
        Authorization: token ? `Bearer ${token}` : '',
        ...(options.header || {}),
      },
      success: (res) => {
        const cost = Date.now() - startAt;
        console.info(`${requestTag} success ${res.statusCode} ${cost}ms`);

        if (res.statusCode === 401) {
          reject(handleUnauthorized());
          return;
        }

        try {
          resolve(resolveApiBody<T>(res.data as ApiResponse<T>, showError, requestTag, cost));
        } catch (err) {
          reject(err);
        }
      },
      fail: (err) => {
        const cost = Date.now() - startAt;
        const requestError = createRequestError(err.errMsg);
        console.warn(`${requestTag} fail ${cost}ms`, err.errMsg);
        if (showError) uni.showToast({ title: requestError.message, icon: 'none' });
        reject(requestError);
      },
    });
  });
}

// uploadFile：统一文件上传封装，用于头像等需要走 uni.uploadFile 的接口。
export function uploadFile<T = unknown>(options: UploadOptions): Promise<T> {
  const token = getToken();
  const showError = options.showError !== false;
  const startAt = Date.now();
  const uploadUrl = API_BASE_URL + options.url;
  const uploadTag = `[upload] POST ${uploadUrl}`;

  console.info(`${uploadTag} start`);

  return new Promise((resolve, reject) => {
    uni.uploadFile({
      url: uploadUrl,
      filePath: options.filePath,
      name: options.name || 'file',
      formData: options.formData,
      timeout: REQUEST_TIMEOUT,
      header: {
        Authorization: token ? `Bearer ${token}` : '',
      },
      success: (res) => {
        const cost = Date.now() - startAt;
        console.info(`${uploadTag} success ${res.statusCode} ${cost}ms`);

        if (res.statusCode === 401) {
          reject(handleUnauthorized());
          return;
        }

        try {
          const body = JSON.parse(res.data) as ApiResponse<T>;
          resolve(resolveApiBody<T>(body, showError, uploadTag, cost));
        } catch (err) {
          if (err instanceof SyntaxError) {
            resolve(res.data as T);
            return;
          }
          reject(err);
        }
      },
      fail: (err) => {
        const cost = Date.now() - startAt;
        const requestError = createRequestError(err.errMsg);
        console.warn(`${uploadTag} fail ${cost}ms`, err.errMsg);
        if (showError) uni.showToast({ title: requestError.message, icon: 'none' });
        reject(requestError);
      },
    });
  });
}

// http：便捷请求对象，按 REST 方法调用。
export const http = {
  get: <T = unknown>(url: string, data?: Record<string, unknown>, showError?: boolean) =>
    request<T>({ url, method: 'GET', data, showError }),
  post: <T = unknown>(url: string, data?: Record<string, unknown>, showError?: boolean) =>
    request<T>({ url, method: 'POST', data, showError }),
  put: <T = unknown>(url: string, data?: Record<string, unknown>, showError?: boolean) =>
    request<T>({ url, method: 'PUT', data, showError }),
  del: <T = unknown>(url: string, data?: Record<string, unknown>, showError?: boolean) =>
    request<T>({ url, method: 'DELETE', data, showError }),
};
