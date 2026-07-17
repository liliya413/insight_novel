import { Router } from 'express';
import { noticeController } from '../controllers/noticeController';

const router = Router();
router.get('/list', noticeController.list);
router.get('/:id', noticeController.detail);
export default router;
