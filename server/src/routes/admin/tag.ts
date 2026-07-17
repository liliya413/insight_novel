import { Router } from 'express';
import { adminTagController } from '../../controllers/adminTagController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminTagController.list);
router.post('/', adminLog({ module: 'tag', action: 'create', description: () => '新增标签' }), adminTagController.create);
router.put('/:id/hot', adminLog({ module: 'tag', action: 'update', description: () => '热门切换', targetIdFrom: 'params', targetIdKey: 'id' }), adminTagController.setHot);
router.put('/:id', adminLog({ module: 'tag', action: 'update', description: () => '更新标签', targetIdFrom: 'params', targetIdKey: 'id' }), adminTagController.update);
router.delete('/:id', adminLog({ module: 'tag', action: 'delete', description: () => '删除标签', targetIdFrom: 'params', targetIdKey: 'id' }), adminTagController.remove);
export default router;
