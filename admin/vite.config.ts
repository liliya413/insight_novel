import { defineConfig } from 'vite';
import vue from '@vitejs/plugin-vue';
import path from 'path';

// localApiTarget：后台管理本地开发代理的后端服务地址。
const localApiTarget = 'http://localhost:3060';

export default defineConfig({
  plugins: [vue()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src'),
    },
  },
  server: {
    port: 5173,
    host: '0.0.0.0',
    proxy: {
      '/api': {
        target: localApiTarget,
        changeOrigin: true,
      },
      '/uploads': {
        target: localApiTarget,
        changeOrigin: true,
      },
    },
  },
  css: {
    preprocessorOptions: {
      scss: {
        additionalData: `@use "@/styles/variables.scss" as *;`,
      },
    },
  },
});
