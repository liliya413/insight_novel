import axios, { AxiosInstance, AxiosResponse } from 'axios';
import { message } from 'ant-design-vue';
import { getToken, clearToken } from '@/utils/auth';

interface ApiResponse<T = unknown> {
  code: number;
  message: string;
  data: T;
}

const request: AxiosInstance = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || '/api',
  timeout: 15000,
});

request.interceptors.request.use((config) => {
  const token = getToken();
  if (token) {
    config.headers = config.headers || {};
    (config.headers as Record<string, string>).Authorization = `Bearer ${token}`;
  }
  return config;
});

request.interceptors.response.use(
  (response: AxiosResponse<ApiResponse>) => {
    const ct = (response.headers['content-type'] || '') as string;
    if (response.config.responseType === 'blob' || ct.includes('octet-stream') || ct.includes('spreadsheet')) {
      return response.data as unknown as AxiosResponse;
    }
    const data = response.data;
    if (!data || typeof data !== 'object' || !('code' in data)) {
      return response.data as unknown as AxiosResponse;
    }
    if (data.code === 200) {
      return data.data as unknown as AxiosResponse;
    }
    if (data.code === 401) {
      clearToken();
      if (location.hash !== '#/login') {
        location.hash = '#/login';
      }
    }
    message.error(data.message || '请求失败');
    return Promise.reject(new Error(data.message || `code=${data.code}`));
  },
  (err) => {
    const status = err.response?.status;
    if (status === 401) {
      clearToken();
      if (location.hash !== '#/login') {
        location.hash = '#/login';
      }
    }
    message.error(err.response?.data?.message || err.message || '网络异常');
    return Promise.reject(err);
  }
);

export default request;
