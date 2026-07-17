import { Router } from 'express';
import { messageController } from '../controllers/messageController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.use(authRequired);
router.get('/list', messageController.list);
router.get('/unread', messageController.unread);
router.put('/read-all', messageController.markAllRead);
router.put('/:id/read', messageController.markRead);
export default router;
