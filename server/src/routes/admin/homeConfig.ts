import { Router } from 'express';
import { adminHomeConfigController } from '../../controllers/adminHomeConfigController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();

router.get('/', adminHomeConfigController.list);
router.put('/', adminLog({ module: 'home-config', action: 'update', description: () => '更新频道配置' }), adminHomeConfigController.update);

export default router;
