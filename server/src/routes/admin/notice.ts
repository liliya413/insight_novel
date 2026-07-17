import { Router } from 'express';
import { adminNoticeController } from '../../controllers/adminNoticeController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminNoticeController.list);
router.get('/:id', adminNoticeController.detail);
router.post('/', adminLog({ module: 'notice', action: 'create', description: () => '新增公告' }), adminNoticeController.create);
router.put('/:id', adminLog({ module: 'notice', action: 'update', description: () => '更新公告', targetIdFrom: 'params', targetIdKey: 'id' }), adminNoticeController.update);
router.delete('/:id', adminLog({ module: 'notice', action: 'delete', description: () => '删除公告', targetIdFrom: 'params', targetIdKey: 'id' }), adminNoticeController.remove);
router.post('/:id/publish', adminLog({ module: 'notice', action: 'push', description: () => '发布公告', targetIdFrom: 'params', targetIdKey: 'id' }), adminNoticeController.publish);
router.post('/:id/recall', adminLog({ module: 'notice', action: 'update', description: () => '撤回公告', targetIdFrom: 'params', targetIdKey: 'id' }), adminNoticeController.recall);
export default router;
