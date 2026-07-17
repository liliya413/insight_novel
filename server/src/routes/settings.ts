import { Router } from 'express';
import { settingsController } from '../controllers/settingsController';

const router = Router();

router.get('/public', settingsController.publicInfo);

export { router as settingsRouter };
export default router;
