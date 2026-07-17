import { Router } from 'express';
import { adminCommentController } from '../../controllers/adminCommentController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminCommentController.list);
router.get('/stats', adminCommentController.stats);
router.put('/batch/audit', adminLog({ module: 'comment', action: 'audit', description: () => '批量审核' }), adminCommentController.batchAudit);
router.put('/:id/audit', adminLog({ module: 'comment', action: 'audit', description: () => '审核评论', targetIdFrom: 'params', targetIdKey: 'id' }), adminCommentController.audit);
router.delete('/:id', adminLog({ module: 'comment', action: 'delete', description: () => '删除评论', targetIdFrom: 'params', targetIdKey: 'id' }), adminCommentController.remove);
export default router;
