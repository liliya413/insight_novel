import { Router } from 'express';
import { authorController } from '../controllers/authorController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.get('/stats', authRequired, authorController.stats);
router.get('/:id', authorController.info);
router.get('/:id/books', authorController.books);
export default router;
