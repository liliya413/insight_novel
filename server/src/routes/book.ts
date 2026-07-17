import { Router } from 'express';
import { bookController } from '../controllers/bookController';
import { authRequired, authOptional } from '../middleware/auth';

const router = Router();
router.get('/home', bookController.home);
router.get('/recommend', bookController.recommend);
router.get('/rank', bookController.rank);
router.get('/list', bookController.list);
router.get('/:id', bookController.detail);
router.get('/:id/chapters', bookController.chapters);
router.get('/:id/chapters/:chapterId', authOptional, bookController.chapter);
export { router as bookRouter };
export default router;
