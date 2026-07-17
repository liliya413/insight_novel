import { Request, Response } from 'express';
import { AdminModel } from '../models/admin';
import { LoginLogModel } from '../models/loginLog';
import { comparePassword, hashPassword } from '../utils/password';
import { signAdminToken } from '../utils/jwt';
import { success, fail } from '../utils/response';

interface LoginAttempt {
  count: number;
  firstAt: number;
  lockedUntil?: number;
}

interface CaptchaRecord {
  code: string;
  expireAt: number;
}

// 登录失败记录，用于限制同一账号短时间内连续试错。
const loginAttempts = new Map<string, LoginAttempt>();
// 图文验证码缓存，当前放在内存中，重启服务会自动清空。
const captchaStore = new Map<string, CaptchaRecord>();
// 账号锁定时长，默认 15 分钟。
const LOCK_DURATION = 15 * 60 * 1000;
// 登录失败统计窗口，默认 1 小时。
const WINDOW = 60 * 60 * 1000;
// 最大连续失败次数。
const MAX_ATTEMPTS = 5;
// 验证码有效期，默认 5 分钟。
const CAPTCHA_TTL = 5 * 60 * 1000;
// 验证码可选字符，去掉容易混淆的字符。
const CAPTCHA_CHARS = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

// 获取请求 IP，优先读取代理转发头。
function getIp(req: Request): string {
  return ((req.headers['x-forwarded-for'] as string) || req.socket.remoteAddress || '').toString();
}

// 生成 4 位图文验证码。
function generateCaptchaCode(): string {
  let code = '';
  for (let i = 0; i < 4; i += 1) {
    code += CAPTCHA_CHARS[Math.floor(Math.random() * CAPTCHA_CHARS.length)];
  }
  return code;
}

// 清理已过期的验证码，避免内存缓存一直增长。
function cleanupCaptcha(): void {
  const now = Date.now();
  for (const [key, item] of captchaStore.entries()) {
    if (item.expireAt <= now) captchaStore.delete(key);
  }
}

// 清理已过期的登录锁定记录。
function cleanupAttempts(): void {
  const now = Date.now();
  for (const [key, item] of loginAttempts.entries()) {
    if (item.lockedUntil && item.lockedUntil <= now) {
      loginAttempts.delete(key);
    }
  }
}

// 校验验证码，成功或失败后都会删除本次验证码，防止重复使用。
function checkCaptcha(captchaId: string, captchaCode: string): boolean {
  cleanupCaptcha();
  const record = captchaStore.get(captchaId);
  if (!record) return false;
  const ok = record.code.toLowerCase() === captchaCode.trim().toLowerCase();
  captchaStore.delete(captchaId);
  return ok && record.expireAt > Date.now();
}

// 记录一次登录失败，达到阈值后临时锁定账号。
function recordFail(username: string, now: number): void {
  const attempt = loginAttempts.get(username);
  if (!attempt || now - attempt.firstAt > WINDOW) {
    loginAttempts.set(username, { count: 1, firstAt: now });
    return;
  }
  attempt.count += 1;
  if (attempt.count >= MAX_ATTEMPTS) {
    attempt.lockedUntil = now + LOCK_DURATION;
  }
}

export const adminAuthController = {
  // 获取图文验证码。
  async captcha(_req: Request, res: Response): Promise<void> {
    cleanupCaptcha();
    const captchaId = `${Date.now()}_${Math.random().toString(36).slice(2, 10)}`;
    const code = generateCaptchaCode();
    captchaStore.set(captchaId, { code, expireAt: Date.now() + CAPTCHA_TTL });
    success(res, {
      captchaId,
      code,
      expireIn: CAPTCHA_TTL,
    });
  },

  // 注册后台普通管理员账号，数据直接写入 admins 表。
  async register(req: Request, res: Response): Promise<void> {
    const { username, password, nickname, captchaId, captchaCode } = req.body || {};
    if (!username || !password) {
      fail(res, 400, '用户名和密码必填');
      return;
    }
    if (String(password).length < 6) {
      fail(res, 400, '密码至少 6 位');
      return;
    }
    if (!captchaId || !captchaCode) {
      fail(res, 400, '请填写验证码');
      return;
    }
    if (!checkCaptcha(String(captchaId), String(captchaCode))) {
      fail(res, 400, '验证码错误或已过期');
      return;
    }

    const exists = await AdminModel.findByUsername(String(username));
    if (exists) {
      fail(res, 409, '用户名已存在');
      return;
    }

    const hashed = await hashPassword(String(password));
    const id = await AdminModel.create({
      username: String(username),
      password: hashed,
      nickname: nickname ? String(nickname) : undefined,
      role: 'normal',
    });
    success(res, { id }, '注册成功');
  },

  // 管理员登录，连续失败会触发短时间锁定。
  async login(req: Request, res: Response): Promise<void> {
    cleanupAttempts();
    const { username, password } = req.body || {};
    if (!username || !password) {
      fail(res, 400, '用户名和密码必填');
      return;
    }

    const ip = getIp(req);
    const ua = (req.headers['user-agent'] as string) || '';
    const attempt = loginAttempts.get(String(username));
    const now = Date.now();
    if (attempt?.lockedUntil && attempt.lockedUntil > now) {
      fail(res, 429, '账号已被锁定，请稍后再试');
      return;
    }

    const admin = await AdminModel.findByUsername(String(username));
    if (!admin) {
      await LoginLogModel.insert({
        adminId: null,
        username: String(username),
        ip,
        userAgent: ua,
        status: 0,
        failReason: '用户不存在',
      });
      recordFail(String(username), now);
      fail(res, 400, '用户名或密码错误');
      return;
    }

    if (admin.status !== 1) {
      await LoginLogModel.insert({
        adminId: admin.id,
        username: String(username),
        ip,
        userAgent: ua,
        status: 0,
        failReason: '已禁用',
      });
      fail(res, 403, '账号已禁用');
      return;
    }

    const ok = await comparePassword(String(password), admin.password);
    if (!ok) {
      await LoginLogModel.insert({
        adminId: admin.id,
        username: String(username),
        ip,
        userAgent: ua,
        status: 0,
        failReason: '密码错误',
      });
      recordFail(String(username), now);
      fail(res, 400, '用户名或密码错误');
      return;
    }

    loginAttempts.delete(String(username));
    await AdminModel.updateLastLogin(admin.id, ip);
    await LoginLogModel.insert({ adminId: admin.id, username: String(username), ip, userAgent: ua, status: 1 });

    const token = signAdminToken({ id: admin.id, role: admin.role });
    success(res, {
      token,
      adminInfo: {
        id: admin.id,
        username: admin.username,
        nickname: admin.nickname,
        avatar: admin.avatar,
        role: admin.role,
      },
    });
  },

  // 退出登录。
  async logout(_req: Request, res: Response): Promise<void> {
    success(res, null, '退出成功');
  },

  // 获取当前登录管理员信息。
  async info(req: Request, res: Response): Promise<void> {
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const admin = await AdminModel.findById(req.admin.id);
    if (!admin) {
      fail(res, 404, '管理员不存在');
      return;
    }
    success(res, {
      id: admin.id,
      username: admin.username,
      nickname: admin.nickname,
      avatar: admin.avatar,
      role: admin.role,
      status: admin.status,
      last_login_at: admin.last_login_at,
      last_login_ip: admin.last_login_ip,
    });
  },

  // 修改当前管理员密码。
  async updatePassword(req: Request, res: Response): Promise<void> {
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const { oldPassword, newPassword } = req.body || {};
    if (!oldPassword || !newPassword) {
      fail(res, 400, '旧密码和新密码必填');
      return;
    }
    if (String(newPassword).length < 6) {
      fail(res, 400, '新密码至少 6 位');
      return;
    }
    const admin = await AdminModel.findById(req.admin.id);
    if (!admin) {
      fail(res, 404, '管理员不存在');
      return;
    }
    const ok = await comparePassword(String(oldPassword), admin.password);
    if (!ok) {
      fail(res, 400, '旧密码不正确');
      return;
    }
    const hashed = await hashPassword(String(newPassword));
    await AdminModel.updatePassword(admin.id, hashed);
    success(res, null, '密码修改成功');
  },

  // 更新当前管理员资料。
  async updateProfile(req: Request, res: Response): Promise<void> {
    if (!req.admin) {
      fail(res, 401, '未登录');
      return;
    }
    const { nickname, avatar } = req.body || {};
    await AdminModel.updateProfile(req.admin.id, { nickname, avatar });
    success(res, null, '更新成功');
  },
};
