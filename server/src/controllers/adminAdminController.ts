import { Request, Response } from 'express';
import { AdminModel } from '../models/admin';
import { hashPassword } from '../utils/password';
import { success, fail, paginate, getPagination } from '../utils/response';

const SUPER_RESERVED_USERNAME = 'admin';

export const adminAdminController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const keyword = req.query.keyword as string | undefined;
    const { list, total } = await AdminModel.list({ keyword, offset, pageSize });
    paginate(res, list, { current, pageSize, total });
  },

  async create(req: Request, res: Response): Promise<void> {
    const { username, password, nickname, role } = req.body || {};
    if (!username || !password) {
      fail(res, 400, '用户名和密码必填');
      return;
    }
    if (String(password).length < 6) {
      fail(res, 400, '密码至少 6 位');
      return;
    }
    const exists = await AdminModel.findByUsername(username);
    if (exists) {
      fail(res, 409, '用户名已存在');
      return;
    }
    const hashed = await hashPassword(password);
    const id = await AdminModel.create({ username, password: hashed, nickname, role: role === 'super' ? 'super' : 'normal' });
    success(res, { id }, '创建成功');
  },

  async update(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const target = await AdminModel.findById(id);
    if (!target) {
      fail(res, 404, '管理员不存在');
      return;
    }
    if (target.username === SUPER_RESERVED_USERNAME && req.body.role && req.body.role !== 'super') {
      fail(res, 403, '不能降级 admin 超级管理员');
      return;
    }
    await AdminModel.updateProfile(id, { nickname: req.body.nickname, avatar: req.body.avatar });
    success(res, null, '更新成功');
  },

  async setStatus(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const target = await AdminModel.findById(id);
    if (!target) {
      fail(res, 404, '管理员不存在');
      return;
    }
    if (target.username === SUPER_RESERVED_USERNAME) {
      fail(res, 403, '不能禁用 admin 超级管理员');
      return;
    }
    const { status } = req.body || {};
    await AdminModel.setStatus(id, status ? 1 : 0);
    success(res, null, '更新成功');
  },

  async resetPassword(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { newPassword } = req.body || {};
    const pwd = String(newPassword || '123456');
    if (pwd.length < 6) {
      fail(res, 400, '密码至少 6 位');
      return;
    }
    const hashed = await hashPassword(pwd);
    await AdminModel.updatePassword(id, hashed);
    success(res, null, '密码重置成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const target = await AdminModel.findById(id);
    if (!target) {
      fail(res, 404, '管理员不存在');
      return;
    }
    if (target.username === SUPER_RESERVED_USERNAME) {
      fail(res, 403, '不能删除 admin 超级管理员');
      return;
    }
    await AdminModel.deleteById(id);
    success(res, null, '删除成功');
  },
};
