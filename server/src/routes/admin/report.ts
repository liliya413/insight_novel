import { Router } from 'express';
import { adminReportController } from '../../controllers/adminReportController';

const router = Router();
router.get('/users', adminReportController.users);
router.get('/content', adminReportController.content);
router.get('/income', adminReportController.income);
router.get('/export', adminReportController.exportExcel);
export default router;
