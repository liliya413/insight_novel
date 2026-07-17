import { Router } from 'express';
import { adminCategoryController } from '../../controllers/adminCategoryController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminCategoryController.list);
router.put('/sort', adminLog({ module: 'category', action: 'update', description: () => '批量排序' }), adminCategoryController.batchSort);
router.post('/', adminLog({ module: 'category', action: 'create', description: () => '新增分类' }), adminCategoryController.create);
router.put('/:id', adminLog({ module: 'category', action: 'update', description: () => '更新分类', targetIdFrom: 'params', targetIdKey: 'id' }), adminCategoryController.update);
router.delete('/:id', adminLog({ module: 'category', action: 'delete', description: () => '删除分类', targetIdFrom: 'params', targetIdKey: 'id' }), adminCategoryController.remove);
export default router;
