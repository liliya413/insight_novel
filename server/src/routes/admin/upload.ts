import { Router } from 'express';
import { adminUploadController } from '../../controllers/adminUploadController';
import { imageUpload } from '../../middleware/upload';

const router = Router();

router.post('/image', imageUpload.single('file'), adminUploadController.uploadImage);

export default router;
