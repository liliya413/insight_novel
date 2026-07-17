import { Router } from 'express';
import { adminBookController } from '../../controllers/adminBookController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminBookController.list);
router.get('/:id', adminBookController.detail);
router.post('/', adminLog({ module: 'book', action: 'create', description: () => '新增小说' }), adminBookController.create);
router.put('/:id', adminLog({ module: 'book', action: 'update', description: () => '更新小说', targetIdFrom: 'params', targetIdKey: 'id' }), adminBookController.update);
router.delete('/:id', adminLog({ module: 'book', action: 'delete', description: () => '删除小说', targetIdFrom: 'params', targetIdKey: 'id' }), adminBookController.remove);
router.put('/:id/status', adminLog({ module: 'book', action: 'update', description: () => '更新状态', targetIdFrom: 'params', targetIdKey: 'id' }), adminBookController.setStatus);
router.put('/:id/recommend', adminLog({ module: 'book', action: 'update', description: () => '推荐切换', targetIdFrom: 'params', targetIdKey: 'id' }), adminBookController.setRecommended);
export default router;
