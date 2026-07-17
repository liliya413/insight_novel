import { createApp } from './app';
import { env } from './config/env';
import { ping } from './config/database';

async function bootstrap(): Promise<void> {
  const app = createApp();
  try {
    await ping();
    // eslint-disable-next-line no-console
    console.log('[db] 数据库连接正常');
  } catch (err) {
    // eslint-disable-next-line no-console
    console.warn('[db] 数据库连接失败（启动继续）:', (err as Error).message);
  }
  app.listen(env.port, () => {
    // eslint-disable-next-line no-console
    console.log(`[server] 星见小说后端服务启动成功: http://localhost:${env.port}`);
  });
}

bootstrap().catch((err) => {
  // eslint-disable-next-line no-console
  console.error('[server] 启动失败:', err);
  process.exit(1);
});
