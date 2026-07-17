import { Router } from 'express';
import { searchController } from '../controllers/searchController';
import { authRequired, authOptional } from '../middleware/auth';

const router = Router();
router.get('/', authOptional, searchController.search);
router.get('/hot', searchController.hot);
router.get('/history', authRequired, searchController.history);
router.delete('/history', authRequired, searchController.clearHistory);
export default router;
