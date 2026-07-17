import { Router } from 'express';
import { bookshelfController } from '../controllers/bookshelfController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.use(authRequired);
router.get('/', bookshelfController.list);
router.post('/', bookshelfController.add);
router.delete('/:bookId', bookshelfController.remove);
router.put('/:bookId/progress', bookshelfController.progress);
export default router;
