import { Router } from 'express';
import { adminLogController } from '../../controllers/adminLogController';
import { superAdminGuard } from '../../middleware/superAdmin';

const router = Router();
router.use(superAdminGuard);
router.get('/operation', adminLogController.listOperation);
router.get('/login', adminLogController.listLogin);
export default router;
