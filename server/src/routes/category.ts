import { Router } from 'express';
import { categoryController } from '../controllers/categoryController';

const router = Router();
router.get('/list', categoryController.list);
export default router;
