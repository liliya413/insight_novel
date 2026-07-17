import { Router } from 'express';
import { tagController } from '../controllers/tagController';

const router = Router();
router.get('/list', tagController.list);
router.get('/hot', tagController.hot);
export default router;
