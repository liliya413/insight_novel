import { Router } from 'express';
import { adminSettingsController } from '../../controllers/adminSettingsController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();
router.get('/', adminSettingsController.list);
router.put('/', adminLog({ module: 'settings', action: 'update', description: () => '更新系统设置' }), adminSettingsController.update);
router.post('/cache/clear', adminLog({ module: 'settings', action: 'update', description: () => '清理缓存' }), adminSettingsController.clearCache);
export default router;
