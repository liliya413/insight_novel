import { Router } from 'express';
import { adminVipPlanController } from '../../controllers/adminVipPlanController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminVipPlanController.list);
router.post('/', adminLog({ module: 'vip-plan', action: 'create', description: () => '新增 VIP 套餐' }), adminVipPlanController.create);
router.put('/:id/status', adminLog({ module: 'vip-plan', action: 'update', description: () => '上下架', targetIdFrom: 'params', targetIdKey: 'id' }), adminVipPlanController.setActive);
router.put('/:id', adminLog({ module: 'vip-plan', action: 'update', description: () => '更新 VIP 套餐', targetIdFrom: 'params', targetIdKey: 'id' }), adminVipPlanController.update);
router.delete('/:id', adminLog({ module: 'vip-plan', action: 'delete', description: () => '删除 VIP 套餐', targetIdFrom: 'params', targetIdKey: 'id' }), adminVipPlanController.remove);
export default router;
