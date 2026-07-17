import { Router } from 'express';
import { adminAuth } from '../../middleware/adminAuth';
import authRouter from './auth';
import dashboardRouter from './dashboard';
import reportRouter from './report';
import bookRouter from './book';
import chapterRouter from './chapter';
import categoryRouter from './category';
import tagRouter from './tag';
import userRouter from './user';
import authorRouter from './author';
import orderRouter from './order';
import vipPlanRouter from './vipPlan';
import commentRouter from './comment';
import noticeRouter from './notice';
import bannerRouter from './banner';
import homeConfigRouter from './homeConfig';
import adminRouter from './admin';
import logRouter from './log';
import uploadRouter from './upload';
import settingsRouter from './settings';
import booklistRouter from './booklist';
import feedbackRouter from './feedback';

const router = Router();

router.use('/auth', authRouter);

router.use(adminAuth);

router.use('/dashboard', dashboardRouter);
router.use('/report', reportRouter);
router.use('/books', bookRouter);
router.use('/chapters', chapterRouter);
router.use('/categories', categoryRouter);
router.use('/tags', tagRouter);
router.use('/users', userRouter);
router.use('/authors', authorRouter);
router.use('/orders', orderRouter);
router.use('/vip-plans', vipPlanRouter);
router.use('/comments', commentRouter);
router.use('/notices', noticeRouter);
router.use('/banners', bannerRouter);
router.use('/home-config', homeConfigRouter);
router.use('/booklists', booklistRouter);
router.use('/admins', adminRouter);
router.use('/logs', logRouter);
router.use('/upload', uploadRouter);
router.use('/settings', settingsRouter);
router.use('/feedbacks', feedbackRouter);

export default router;
