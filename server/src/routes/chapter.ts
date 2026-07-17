import { Router } from 'express';
import { chapterController } from '../controllers/chapterController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.post('/', authRequired, chapterController.create);
router.put('/:id', authRequired, chapterController.update);
router.delete('/:id', authRequired, chapterController.remove);
export default router;
