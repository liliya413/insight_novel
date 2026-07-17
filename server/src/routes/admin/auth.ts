import { Router } from 'express';
import { adminAuthController } from '../../controllers/adminAuthController';
import { adminAuth } from '../../middleware/adminAuth';
import { adminLog } from '../../middleware/adminLog';

const router = Router();

router.get('/captcha', adminAuthController.captcha);
router.post(
  '/register',
  adminLog({ module: 'auth', action: 'register', description: () => '管理员注册' }),
  adminAuthController.register
);
router.post(
  '/login',
  adminLog({ module: 'auth', action: 'login', description: () => '管理员登录' }),
  adminAuthController.login
);
router.post(
  '/logout',
  adminAuth,
  adminLog({ module: 'auth', action: 'logout', description: () => '管理员退出' }),
  adminAuthController.logout
);
router.get('/info', adminAuth, adminAuthController.info);
router.put(
  '/password',
  adminAuth,
  adminLog({ module: 'auth', action: 'update', description: () => '修改密码' }),
  adminAuthController.updatePassword
);
router.put(
  '/profile',
  adminAuth,
  adminLog({ module: 'auth', action: 'update', description: () => '更新资料' }),
  adminAuthController.updateProfile
);

export default router;
