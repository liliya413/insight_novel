import { Router } from 'express';
import { adminDashboardController } from '../../controllers/adminDashboardController';

const router = Router();
router.get('/stats', adminDashboardController.stats);
router.get('/trend', adminDashboardController.trend);
router.get('/category-stats', adminDashboardController.categoryStats);
router.get('/hot-books', adminDashboardController.hotBooks);
router.get('/latest-users', adminDashboardController.latestUsers);
router.get('/income-trend', adminDashboardController.incomeTrend);
router.get('/user-growth', adminDashboardController.userGrowth);
router.get('/pending-summary', adminDashboardController.pendingSummary);
export default router;
