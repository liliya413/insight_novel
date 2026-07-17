import { Router } from 'express';
import { adminAuthorController } from '../../controllers/adminAuthorController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminAuthorController.list);
router.get('/:id', adminAuthorController.detail);
router.put('/:id/demote', adminLog({ module: 'author', action: 'update', description: () => '降级为读者', targetIdFrom: 'params', targetIdKey: 'id' }), adminAuthorController.demote);
export default router;
