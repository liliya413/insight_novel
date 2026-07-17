import { Router } from 'express';
import { adminOrderController } from '../../controllers/adminOrderController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminOrderController.list);
router.get('/:id', adminOrderController.detail);
router.put('/:id/refund', adminLog({ module: 'order', action: 'refund', description: () => '订单退款', targetIdFrom: 'params', targetIdKey: 'id' }), adminOrderController.refund);
export default router;
