import { Router } from 'express';
import { adminChapterController } from '../../controllers/adminChapterController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminChapterController.list);
router.post('/batch/import', adminLog({ module: 'chapter', action: 'create', description: () => '批量导入章节' }), adminChapterController.batchImport);
router.get('/:id', adminChapterController.detail);
router.post('/', adminLog({ module: 'chapter', action: 'create', description: () => '新增章节' }), adminChapterController.create);
router.put('/batch/status', adminLog({ module: 'chapter', action: 'update', description: () => '批量上下架' }), adminChapterController.batchPublish);
router.put('/:id', adminLog({ module: 'chapter', action: 'update', description: () => '更新章节', targetIdFrom: 'params', targetIdKey: 'id' }), adminChapterController.update);
router.delete('/:id', adminLog({ module: 'chapter', action: 'delete', description: () => '删除章节', targetIdFrom: 'params', targetIdKey: 'id' }), adminChapterController.remove);
export default router;
