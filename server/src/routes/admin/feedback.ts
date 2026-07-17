import { Router } from 'express';
import { adminFeedbackController } from '../../controllers/adminFeedbackController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminFeedbackController.list);
router.put('/:id/status', adminLog({ module: 'feedback', action: 'update', description: () => '处理反馈', targetIdFrom: 'params', targetIdKey: 'id' }), adminFeedbackController.updateStatus);
router.delete('/:id', adminLog({ module: 'feedback', action: 'delete', description: () => '删除反馈', targetIdFrom: 'params', targetIdKey: 'id' }), adminFeedbackController.remove);

export default router;
