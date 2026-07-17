import { Request, Response } from 'express';
import https from 'https';
import { UserModel } from '../models/user';
import { hashPassword, comparePassword } from '../utils/password';
import { signUserToken } from '../utils/jwt';
import { success, fail } from '../utils/response';
import { env } from '../config/env';

// smsCodes：开发环境短信验证码缓存，生产环境可替换为 Redis 或短信服务回调校验。
const smsCodes = new Map<string, { code: string; expireAt: number }>();
// SMS_TTL：短信验证码有效期，单位毫秒。
const SMS_TTL = 5 * 60 * 1000;

// genCode：生成 6 位数字验证码。
function genCode(): string {
  return String(Math.floor(100000 + Math.random() * 900000));
}

export const authController = {
  // wxLogin：微信小程序登录，前端只需要传 code，后端通过 jscode2session 换取 openid。
  async wxLogin(req: Request, res: Response): Promise<void> {
    const { code, nickname, avatar } = req.body || {};
    if (!code) {
      fail(res, 400, 'code 必填');
      return;
    }

    // openid：微信用户在当前小程序下的唯一身份标识。
    let openid: string;
    // unionid：同一开放平台主体下的用户统一标识，微信未返回时为空。
    let unionid: string | undefined;
    const { appId, secret } = env.wx;

    if (!appId || !secret) {
      openid = `dev_${String(code).slice(0, 16)}_${Date.now()}`;
    } else {
      const wxRes = await code2Session(appId, secret, String(code));
      if (wxRes.errcode) {
        const msg = wxRes.errcode === 40029 ? 'code 无效或已过期，请重新登录'
          : wxRes.errcode === 45011 ? '请求过于频繁，请稍后再试'
          : `微信登录失败(${wxRes.errcode})`;
        fail(res, 400, msg);
        return;
      }
      openid = wxRes.openid;
      unionid = wxRes.unionid;
    }

    let user = await UserModel.findByOpenid(openid);
    if (!user) {
      const id = await UserModel.createWxUser({
        openid,
        unionid,
        nickname: nickname || '微信用户',
        avatar,
      });
      user = await UserModel.findById(id);
    }
    if (!user) {
      fail(res, 500, '创建用户失败');
      return;
    }
    await UserModel.updateLastLogin(user.id);
    const token = signUserToken({ id: user.id, role: user.role });
    success(res, {
      token,
      userInfo: buildUserInfo(user),
    });
  },

  // sendSms：发送短信验证码，当前项目返回验证码便于本地调试。
  async sendSms(req: Request, res: Response): Promise<void> {
    const { phone } = req.body || {};
    if (!phone || !/^\d{11}$/.test(String(phone))) {
      fail(res, 400, '手机号格式错误');
      return;
    }
    const code = genCode();
    smsCodes.set(phone, { code, expireAt: Date.now() + SMS_TTL });
    success(res, { code }, '验证码已发送');
  },

  // phoneLogin：手机号验证码或密码登录，保留给已有功能模块使用。
  async phoneLogin(req: Request, res: Response): Promise<void> {
    const { phone, code, password } = req.body || {};
    if (!phone) {
      fail(res, 400, '手机号必填');
      return;
    }
    if (code) {
      const rec = smsCodes.get(phone);
      if (!rec || rec.expireAt < Date.now() || rec.code !== String(code)) {
        fail(res, 400, '验证码错误或已过期');
        return;
      }
      smsCodes.delete(phone);
      let user = await UserModel.findByPhone(phone);
      if (!user) {
        const hashed = await hashPassword(genCode());
        const id = await UserModel.createPhoneUser({ phone, password: hashed });
        user = await UserModel.findById(id);
      }
      if (!user) {
        fail(res, 500, '创建用户失败');
        return;
      }
      await UserModel.updateLastLogin(user.id);
      const token = signUserToken({ id: user.id, role: user.role });
      success(res, { token, userInfo: buildUserInfo(user) });
      return;
    }
    if (password) {
      const user = await UserModel.findByPhone(phone);
      if (!user || !user.password) {
        fail(res, 400, '账号或密码错误');
        return;
      }
      const ok = await comparePassword(password, user.password);
      if (!ok) {
        fail(res, 400, '账号或密码错误');
        return;
      }
      await UserModel.updateLastLogin(user.id);
      const token = signUserToken({ id: user.id, role: user.role });
      success(res, { token, userInfo: buildUserInfo(user) });
      return;
    }
    fail(res, 400, '请提供验证码或密码');
  },

  // logout：退出登录，JWT 模式下主要由前端清理 token。
  async logout(_req: Request, res: Response): Promise<void> {
    success(res, null, '已退出');
  },

  // refresh：刷新当前用户 token。
  async refresh(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const token = signUserToken({ id: req.user.id, role: req.user.role });
    success(res, { token });
  },
};

// buildUserInfo：整理返回给前端的用户资料字段。
function buildUserInfo(user: { id: number; nickname: string | null; avatar: string | null; phone: string | null; role: string; vip_expire_time: string | null }) {
  return {
    id: user.id,
    nickname: user.nickname,
    avatar: user.avatar,
    phone: user.phone,
    role: user.role,
    isVip: user.vip_expire_time ? new Date(user.vip_expire_time).getTime() > Date.now() : false,
    vipExpireTime: user.vip_expire_time,
  };
}

// WxSessionRes：微信 jscode2session 接口返回结构。
interface WxSessionRes {
  openid: string;
  session_key: string;
  unionid?: string;
  errcode?: number;
  errmsg?: string;
}

// code2Session：调用微信官方接口，用小程序 code 换取 openid/session_key。
function code2Session(appId: string, secret: string, code: string): Promise<WxSessionRes> {
  const url = `https://api.weixin.qq.com/sns/jscode2session?appid=${appId}&secret=${secret}&js_code=${code}&grant_type=authorization_code`;
  return new Promise((resolve, reject) => {
    https.get(url, { timeout: 20000 }, (resp) => {
      let data = '';
      resp.on('data', (chunk) => { data += chunk; });
      resp.on('end', () => {
        try {
          resolve(JSON.parse(data) as WxSessionRes);
        } catch {
          reject(new Error('微信接口返回解析失败'));
        }
      });
    }).on('error', (e) => reject(e))
      .on('timeout', function (this: ReturnType<typeof https.get>) {
        this.destroy();
        reject(new Error('微信接口请求超时'));
      });
  });
}
