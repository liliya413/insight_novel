import { Router } from 'express';
import { favoriteController } from '../controllers/favoriteController';
import { authRequired } from '../middleware/auth';

const router = Router();
router.use(authRequired);
router.get('/', favoriteController.list);
router.post('/', favoriteController.add);
router.delete('/:bookId', favoriteController.remove);

export default router;
