import { Router } from 'express';
import { vipController } from '../controllers/vipController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.get('/plans', vipController.plans);
router.post('/wxpay/notify', vipController.wxPayNotify);
router.get('/status', authRequired, vipController.status);
router.post('/order', authRequired, vipController.createOrder);
router.post('/pay', authRequired, vipController.pay);
router.get('/order/:orderNo/status', authRequired, vipController.orderStatus);
router.get('/orders', authRequired, vipController.myOrders);
export default router;
