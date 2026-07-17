import { Router } from 'express';
import { adminAdminController } from '../../controllers/adminAdminController';
import { adminLog } from '../../middleware/adminLog';
import { superAdminGuard } from '../../middleware/superAdmin';

const router = Router();
router.use(superAdminGuard);
router.get('/', adminAdminController.list);
router.post('/', adminLog({ module: 'admin', action: 'create', description: () => '新增管理员' }), adminAdminController.create);
router.put('/:id/status', adminLog({ module: 'admin', action: 'update', description: () => '启用/禁用', targetIdFrom: 'params', targetIdKey: 'id' }), adminAdminController.setStatus);
router.put('/:id/reset-password', adminLog({ module: 'admin', action: 'update', description: () => '重置密码', targetIdFrom: 'params', targetIdKey: 'id' }), adminAdminController.resetPassword);
router.put('/:id', adminLog({ module: 'admin', action: 'update', description: () => '更新管理员', targetIdFrom: 'params', targetIdKey: 'id' }), adminAdminController.update);
router.delete('/:id', adminLog({ module: 'admin', action: 'delete', description: () => '删除管理员', targetIdFrom: 'params', targetIdKey: 'id' }), adminAdminController.remove);
export default router;
