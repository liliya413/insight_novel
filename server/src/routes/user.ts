import { Router } from 'express';
import { userController } from '../controllers/userController';
import { authRequired } from '../middleware/auth';
import { imageUpload } from '../middleware/upload';

const router = Router();
router.get('/profile', authRequired, userController.profile);
router.get('/center', authRequired, userController.center);
router.put('/profile', authRequired, userController.updateProfile);
router.put('/avatar', authRequired, userController.updateAvatar);
router.post('/avatar/upload', authRequired, imageUpload.single('file'), userController.uploadAvatar);
router.put('/password', authRequired, userController.updatePassword);
export default router;
