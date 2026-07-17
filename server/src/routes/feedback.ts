import { Router } from 'express';
import { feedbackController } from '../controllers/feedbackController';
import { authOptional, authRequired } from '../middleware/auth';

const router = Router();
router.post('/', authOptional, feedbackController.create);
router.get('/my', authRequired, feedbackController.myList);

export default router;
