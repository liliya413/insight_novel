import { Router } from 'express';
import { adminBooklistController } from '../../controllers/adminBooklistController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();

router.get('/', adminBooklistController.list);
router.get('/:id', adminBooklistController.detail);
router.post('/', adminLog({ module: 'booklist', action: 'create', description: () => '新增书单' }), adminBooklistController.create);
router.put('/:id/status', adminLog({ module: 'booklist', action: 'update', description: () => '书单上下架', targetIdFrom: 'params', targetIdKey: 'id' }), adminBooklistController.setActive);
router.put('/:id', adminLog({ module: 'booklist', action: 'update', description: () => '更新书单', targetIdFrom: 'params', targetIdKey: 'id' }), adminBooklistController.update);
router.delete('/:id', adminLog({ module: 'booklist', action: 'delete', description: () => '删除书单', targetIdFrom: 'params', targetIdKey: 'id' }), adminBooklistController.remove);

export default router;
