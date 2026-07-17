import { Router } from 'express';
import { downloadController } from '../controllers/downloadController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.use(authRequired);
router.get('/', downloadController.list);
router.post('/', downloadController.add);
router.delete('/', downloadController.clear);
router.delete('/:id', downloadController.remove);

export default router;
