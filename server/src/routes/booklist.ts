import { Router } from 'express';
import { booklistController } from '../controllers/booklistController';

const router = Router();

router.get('/list', booklistController.list);
router.get('/:id', booklistController.detail);

export { router as booklistRouter };
export default router;
