import express, { Application } from 'express';
import cors from 'cors';
import path from 'path';
import { env } from './config/env';
import { requestLogger } from './middleware/logger';
import { notFoundHandler, errorHandler } from './middleware/errorHandler';

import authRouter from './routes/auth';
import userRouter from './routes/user';
import bookRouter from './routes/book';
import chapterRouter from './routes/chapter';
import categoryRouter from './routes/category';
import commentRouter from './routes/comment';
import bookshelfRouter from './routes/bookshelf';
import searchRouter from './routes/search';
import vipRouter from './routes/vip';
import messageRouter from './routes/message';
import authorRouter from './routes/author';
import tagRouter from './routes/tag';
import noticeRouter from './routes/notice';
import settingsRouter from './routes/settings';
import booklistRouter from './routes/booklist';
import favoriteRouter from './routes/favorite';
import readHistoryRouter from './routes/readHistory';
import downloadRouter from './routes/download';
import feedbackRouter from './routes/feedback';

import adminRouter from './routes/admin';

export function createApp(): Application {
  const app = express();

  app.set('trust proxy', true);
  app.use(cors());
  app.use('/api/vip/wxpay/notify', express.text({ type: '*/*' }));
  // jsonLimit：允许后台一次性提交长篇 txt 解析后的章节内容。
  const jsonLimit = '50mb';
  app.use(express.json({ limit: jsonLimit }));
  app.use(express.urlencoded({ extended: true }));
  app.use(requestLogger);

  app.use('/uploads', express.static(path.resolve(process.cwd(), env.upload.dir)));

  app.get('/api/health', (_req, res) => {
    res.json({ code: 200, message: 'ok', data: { service: 'storys_workshop-server', uptime: process.uptime() } });
  });

  app.use('/api/auth', authRouter);
  app.use('/api/user', userRouter);
  app.use('/api/book', bookRouter);
  app.use('/api/chapter', chapterRouter);
  app.use('/api/category', categoryRouter);
  app.use('/api/comment', commentRouter);
  app.use('/api/bookshelf', bookshelfRouter);
  app.use('/api/search', searchRouter);
  app.use('/api/vip', vipRouter);
  app.use('/api/message', messageRouter);
  app.use('/api/author', authorRouter);
  app.use('/api/tag', tagRouter);
  app.use('/api/notice', noticeRouter);
  app.use('/api/settings', settingsRouter);
  app.use('/api/booklist', booklistRouter);
  app.use('/api/favorite', favoriteRouter);
  app.use('/api/read-history', readHistoryRouter);
  app.use('/api/download', downloadRouter);
  app.use('/api/feedback', feedbackRouter);

  app.use('/api/admin', adminRouter);

  app.use(notFoundHandler);
  app.use(errorHandler);

  return app;
}
