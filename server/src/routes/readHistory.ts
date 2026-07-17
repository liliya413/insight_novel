import { Router } from 'express';
import { readHistoryController } from '../controllers/readHistoryController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.use(authRequired);
router.get('/', readHistoryController.list);
router.delete('/', readHistoryController.clear);

export default router;
