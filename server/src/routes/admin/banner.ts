import { Router } from 'express';
import { adminBannerController } from '../../controllers/adminBannerController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminBannerController.list);
router.put('/sort', adminLog({ module: 'banner', action: 'update', description: () => '批量排序' }), adminBannerController.batchSort);
router.post('/', adminLog({ module: 'banner', action: 'create', description: () => '新增轮播' }), adminBannerController.create);
router.put('/:id/status', adminLog({ module: 'banner', action: 'update', description: () => '状态切换', targetIdFrom: 'params', targetIdKey: 'id' }), adminBannerController.setStatus);
router.put('/:id', adminLog({ module: 'banner', action: 'update', description: () => '更新轮播', targetIdFrom: 'params', targetIdKey: 'id' }), adminBannerController.update);
router.delete('/:id', adminLog({ module: 'banner', action: 'delete', description: () => '删除轮播', targetIdFrom: 'params', targetIdKey: 'id' }), adminBannerController.remove);
export default router;
