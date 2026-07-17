import { Request, Response } from 'express';
import { UserModel } from '../models/user';
import { hashPassword, comparePassword } from '../utils/password';
import { uploadImageToCos } from '../services/cosStorage';
import { success, fail } from '../utils/response';

// getVipExpireTime：统一读取用户会员到期时间，返回给前端使用。
function getVipExpireTime(user: { vip_expire_time: string | null }): string | null {
  return user.vip_expire_time || null;
}

// isUserVip：根据会员到期时间判断当前用户是否仍是会员。
function isUserVip(user: { vip_expire_time: string | null }): boolean {
  const expireTime = getVipExpireTime(user);
  return expireTime ? new Date(expireTime).getTime() > Date.now() : false;
}

export const userController = {
  // profile：获取当前登录用户资料。
  async profile(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const user = await UserModel.findById(req.user.id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    const { password: _password, ...rest } = user;
    void _password;
    success(res, {
      ...rest,
      isVip: isUserVip(user),
      vipExpireTime: getVipExpireTime(user),
    });
  },

  // center：获取用户中心首页所需的用户资料、会员状态和业务统计。
  async center(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    // user：当前登录用户资料。
    const user = await UserModel.findById(req.user.id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    // password：解构丢弃密码字段，避免返回敏感信息。
    const { password: _password, ...userInfo } = user;
    void _password;
    // stats：用户中心聚合统计。
    const stats = await UserModel.getCenterStats(req.user.id);
    success(res, {
      userInfo: {
        ...userInfo,
        isVip: isUserVip(user),
        vipExpireTime: getVipExpireTime(user),
      },
      stats,
    });
  },

  // updateProfile：更新用户基础资料，登录页补全昵称和头像也复用该接口。
  async updateProfile(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { nickname, avatar, gender, signature, email } = req.body || {};
    await UserModel.updateProfile(req.user.id, { nickname, avatar, gender, signature, email });
    success(res, null, '更新成功');
  },

  // updateAvatar：根据已上传好的头像地址更新用户头像。
  async updateAvatar(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { avatar } = req.body || {};
    if (!avatar) {
      fail(res, 400, 'avatar 必填');
      return;
    }
    await UserModel.updateProfile(req.user.id, { avatar });
    success(res, null, '更新成功');
  },

  // uploadAvatar：上传用户头像到腾讯云 COS 的 avatar 目录，并同步更新用户头像地址。
  async uploadAvatar(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    if (!req.file) {
      fail(res, 400, '请选择头像文件');
      return;
    }

    const file = await uploadImageToCos({ file: req.file, scene: 'avatar' });
    await UserModel.updateProfile(req.user.id, { avatar: file.url });
    // user：重新读取数据库中的用户资料，确认头像字段已经真实写入。
    const user = await UserModel.findById(req.user.id);
    if (!user?.avatar) {
      fail(res, 500, '头像已上传，但用户资料更新失败');
      return;
    }
    // password：解构丢弃密码字段，避免上传接口返回敏感信息。
    const { password: _password, ...userInfo } = user;
    void _password;

    success(res, {
      url: file.url,
      avatar: user.avatar,
      userInfo: {
        ...userInfo,
        isVip: isUserVip(user),
        vipExpireTime: getVipExpireTime(user),
      },
      path: file.key,
      key: file.key,
      filename: file.filename,
      size: file.size,
      mimetype: file.mimetype,
    }, '上传成功');
  },

  // updatePassword：修改用户密码，已有密码用户需要校验旧密码。
  async updatePassword(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { oldPassword, newPassword } = req.body || {};
    if (!newPassword || String(newPassword).length < 6) {
      fail(res, 400, '新密码至少 6 位');
      return;
    }
    const user = await UserModel.findById(req.user.id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    if (user.password) {
      if (!oldPassword) {
        fail(res, 400, '请输入旧密码');
        return;
      }
      const ok = await comparePassword(oldPassword, user.password);
      if (!ok) {
        fail(res, 400, '旧密码不正确');
        return;
      }
    }
    const hashed = await hashPassword(newPassword);
    await UserModel.setPassword(user.id, hashed);
    success(res, null, '密码修改成功');
  },
};
