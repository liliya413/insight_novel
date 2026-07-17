import { Router } from 'express';
import { commentController } from '../controllers/commentController';
import { authOptional, authRequired } from '../middleware/auth';

const router = Router();
router.get('/book/:bookId', authOptional, commentController.listByBook);
router.get('/my/list', authRequired, commentController.myList);
router.post('/', authRequired, commentController.create);
router.delete('/:id', authRequired, commentController.remove);
router.put('/:id/like', authRequired, commentController.like);
export default router;
