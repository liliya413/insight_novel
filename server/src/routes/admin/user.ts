import { Router } from 'express';
import { adminUserController } from '../../controllers/adminUserController';
import { adminLog } from '../../middleware/adminLog';

const router = Router();

router.get('/', adminUserController.list);
router.get('/:id', adminUserController.detail);
router.get('/:id/orders', adminUserController.orders);
router.get('/:id/history', adminUserController.history);
router.get('/:id/comments', adminUserController.comments);
router.put('/:id', adminLog({ module: 'user', action: 'update', description: () => '编辑用户信息', targetIdFrom: 'params', targetIdKey: 'id' }), adminUserController.update);
router.put('/:id/status', adminLog({ module: 'user', action: 'update', description: () => '启用/禁用用户', targetIdFrom: 'params', targetIdKey: 'id' }), adminUserController.setStatus);
router.put('/:id/role', adminLog({ module: 'user', action: 'update', description: () => '调整用户角色', targetIdFrom: 'params', targetIdKey: 'id' }), adminUserController.setRole);
router.put('/:id/reset-password', adminLog({ module: 'user', action: 'update', description: () => '重置用户密码', targetIdFrom: 'params', targetIdKey: 'id' }), adminUserController.resetPassword);
router.delete('/:id', adminLog({ module: 'user', action: 'delete', description: () => '删除用户', targetIdFrom: 'params', targetIdKey: 'id' }), adminUserController.remove);

export default router;
