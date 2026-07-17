import { Request, Response } from 'express';
import { UserModel } from '../models/user';
import { CommentModel } from '../models/comment';
import { ReadHistoryModel } from '../models/readHistory';
import { VipOrderModel } from '../models/vipOrder';
import { hashPassword } from '../utils/password';
import { success, fail, paginate, getPagination } from '../utils/response';

export const adminUserController = {
  async list(req: Request, res: Response): Promise<void> {
    const { current, pageSize, offset } = getPagination(req.query);
    const { keyword, role, status, startDate, endDate } = req.query as Record<string, string>;
    const { list, total } = await UserModel.list({
      keyword,
      role: role as 'reader' | 'author' | undefined,
      status: status !== undefined ? (Number(status) as 0 | 1) : undefined,
      startDate,
      endDate,
      offset,
      pageSize,
    });
    paginate(res, list, { current, pageSize, total });
  },

  async detail(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const user = await UserModel.findById(id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    const { password: _password, ...rest } = user;
    void _password;
    success(res, rest);
  },

  async orders(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const list = await VipOrderModel.listByUser(id);
    success(res, list);
  },

  async history(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const list = await ReadHistoryModel.listByUser(id);
    success(res, list);
  },

  async comments(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const list = await CommentModel.listByUser(id);
    success(res, list);
  },

  // update：后台编辑用户基础资料、角色和账号状态。
  async update(req: Request, res: Response): Promise<void> {
    // id：当前需要编辑的用户 ID。
    const id = Number(req.params.id);
    // body 字段：后台编辑表单允许提交的用户资料。
    const { nickname, phone, email, avatar, gender, signature, role, status } = req.body || {};
    if (role !== undefined && !['reader', 'author'].includes(role)) {
      fail(res, 400, '角色非法');
      return;
    }
    if (status !== undefined && ![0, 1, '0', '1', false, true].includes(status)) {
      fail(res, 400, '状态非法');
      return;
    }
    if (gender !== undefined && ![0, 1, 2, '0', '1', '2'].includes(gender)) {
      fail(res, 400, '性别非法');
      return;
    }
    if (phone && !/^1\d{10}$/.test(String(phone))) {
      fail(res, 400, '手机号格式不正确');
      return;
    }

    // normalizedStatus：兼容表单数字和接口字符串，保证 "0" 不会被误判为启用。
    const normalizedStatus = status === undefined ? undefined : Number(status);
    // updateData：后台用户编辑表单提交的安全字段集合。
    const updateData = {
      nickname: nickname === '' ? null : nickname,
      phone: phone === '' ? null : phone,
      email: email === '' ? null : email,
      avatar: avatar === '' ? null : avatar,
      gender: gender === undefined ? undefined : Number(gender),
      signature: signature === '' ? null : signature,
      role,
      status: normalizedStatus === undefined ? undefined : (normalizedStatus ? 1 : 0),
    };
    await UserModel.updateByAdmin(id, updateData);
    success(res, null, '更新成功');
  },

  async setStatus(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { status } = req.body || {};
    await UserModel.setStatus(id, status ? 1 : 0);
    success(res, null, '更新成功');
  },

  async setRole(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    const { role } = req.body || {};
    if (!['reader', 'author'].includes(role)) {
      fail(res, 400, '角色非法');
      return;
    }
    await UserModel.setRole(id, role);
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
    await UserModel.setPassword(id, hashed);
    success(res, null, '密码重置成功');
  },

  async remove(req: Request, res: Response): Promise<void> {
    const id = Number(req.params.id);
    await UserModel.deleteById(id);
    success(res, null, '删除成功');
  },
};
