import { Router } from 'express';
import { authController } from '../controllers/authController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.post('/wx-login', authController.wxLogin);
router.post('/sms', authController.sendSms);
router.post('/phone-login', authController.phoneLogin);
router.post('/logout', authRequired, authController.logout);
router.post('/refresh', authRequired, authController.refresh);
export default router;
