import { Request, Response } from 'express';
import { VipPlanModel } from '../models/vipPlan';
import { VipOrderModel } from '../models/vipOrder';
import { UserModel } from '../models/user';
import { SystemSettingsModel } from '../models/systemSettings';
import { generateOrderNo } from '../utils/orderNo';
import { success, fail } from '../utils/response';
import { env } from '../config/env';
import { createMiniProgramPay, parseXml, verifyNotify, WxPayRuntimeConfig } from '../services/wxPay';

// calcVipExpire：根据套餐和用户当前会员时间计算新的会员过期时间。
function calcVipExpire(plan: { duration_days: number }, currentExpire?: string | null): Date {
  const now = new Date();
  if (plan.duration_days < 0) return new Date('2099-12-31 23:59:59');
  let expire = new Date(now.getTime() + plan.duration_days * 24 * 3600 * 1000);
  if (currentExpire) {
    const current = new Date(currentExpire);
    if (current.getTime() > now.getTime()) {
      expire = new Date(current.getTime() + plan.duration_days * 24 * 3600 * 1000);
    }
  }
  return expire;
}

// WxPayRuntimeOptions：本次支付使用的开关和微信支付参数。
interface WxPayRuntimeOptions {
  enabled: boolean;
  mockEnabled: boolean;
  config: WxPayRuntimeConfig;
}

// getWxPayRuntimeOptions：读取后台系统设置并用环境变量兜底，生成微信支付运行配置。
async function getWxPayRuntimeOptions(): Promise<WxPayRuntimeOptions> {
  const [enabled, mockEnabled, mchId, notifyUrl] = await Promise.all([
    SystemSettingsModel.getValue('wx_pay_enabled'),
    SystemSettingsModel.getValue('wx_pay_mock_enabled'),
    SystemSettingsModel.getValue('wx_pay_mch_id'),
    SystemSettingsModel.getValue('wx_pay_notify_url'),
  ]);

  return {
    enabled: enabled === null ? env.wxPay.enabled : enabled === '1',
    mockEnabled: mockEnabled === null ? env.wxPay.mockEnabled : mockEnabled !== '0',
    config: {
      appId: env.wx.appId,
      mchId: mchId || env.wxPay.mchId,
      apiKey: env.wxPay.apiKey,
      notifyUrl: notifyUrl || env.wxPay.notifyUrl,
      body: env.wxPay.body,
    },
  };
}

export const vipController = {
  async plans(_req: Request, res: Response): Promise<void> {
    const list = await VipPlanModel.listActive();
    success(res, list);
  },

  async status(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const user = await UserModel.findById(req.user.id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    success(res, {
      isVip: user.vip_expire_time ? new Date(user.vip_expire_time).getTime() > Date.now() : false,
      vipExpireTime: user.vip_expire_time,
    });
  },

  async createOrder(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { planId, payMethod } = req.body || {};
    if (!planId) {
      fail(res, 400, 'planId 必填');
      return;
    }
    const plan = await VipPlanModel.findById(Number(planId));
    if (!plan || plan.is_active !== 1) {
      fail(res, 404, '套餐不存在或已下架');
      return;
    }
    const orderNo = generateOrderNo();
    await VipOrderModel.create({
      order_no: orderNo,
      user_id: req.user.id,
      plan_id: plan.id,
      plan_type: plan.code,
      amount: plan.price,
      pay_method: payMethod || 'wechat',
    });
    success(res, { orderNo, amount: plan.price });
  },

  async pay(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const { orderNo, payMethod } = req.body || {};
    if (!orderNo) {
      fail(res, 400, 'orderNo 必填');
      return;
    }
    const order = await VipOrderModel.findByOrderNo(orderNo);
    if (!order || order.user_id !== req.user.id) {
      fail(res, 404, '订单不存在');
      return;
    }
    if (order.status !== 0) {
      fail(res, 400, '订单状态不可支付');
      return;
    }
    const plan = await VipPlanModel.findById(order.plan_id);
    if (!plan) {
      fail(res, 404, '套餐不存在');
      return;
    }
    const user = await UserModel.findById(req.user.id);
    if (!user) {
      fail(res, 404, '用户不存在');
      return;
    }
    const method = String(payMethod || order.pay_method || 'wechat');
    await VipOrderModel.updatePayMethod(order.id, method);

    const wxPayOptions = await getWxPayRuntimeOptions();
    if (method === 'wechat' && wxPayOptions.enabled) {
      const clientIp = String(req.headers['x-forwarded-for'] || '').split(',')[0] || req.ip || '127.0.0.1';
      const payment = await createMiniProgramPay({ ...order, pay_method: method }, user, clientIp, wxPayOptions.config);
      success(res, { paid: false, payment, orderNo: order.order_no });
      return;
    }

    if (!wxPayOptions.mockEnabled) {
      fail(res, 400, '当前支付方式未启用，请配置微信支付');
      return;
    }

    const expire = calcVipExpire(plan, user.vip_expire_time);
    await VipOrderModel.markPaid(order.id, expire, `MOCK${Date.now()}`);
    await UserModel.setVipExpire(req.user.id, expire);
    await UserModel.addConsumption(req.user.id, Number(order.amount));
    success(res, { paid: true, vipExpireTime: expire, mock: true });
  },

  // orderStatus：查询当前用户指定会员订单的支付状态，供小程序支付后轮询确认。
  async orderStatus(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    // orderNo：客户端正在确认的商户订单号。
    const orderNo = String(req.params.orderNo || '');
    if (!orderNo) {
      fail(res, 400, 'orderNo 必填');
      return;
    }
    const order = await VipOrderModel.findByOrderNo(orderNo);
    if (!order || order.user_id !== req.user.id) {
      fail(res, 404, '订单不存在');
      return;
    }
    success(res, {
      orderNo: order.order_no,
      status: order.status,
      paidAt: order.paid_at,
      expireAt: order.expire_at,
    });
  },

  // wxPayNotify：接收微信支付结果通知，校验签名后开通会员。
  async wxPayNotify(req: Request, res: Response): Promise<void> {
    const rawBody = typeof req.body === 'string' ? req.body : '';
    const notify = parseXml(rawBody);
    const wxPayOptions = await getWxPayRuntimeOptions();
    if (notify.return_code !== 'SUCCESS' || notify.result_code !== 'SUCCESS' || !verifyNotify(notify, wxPayOptions.config.apiKey)) {
      res.type('xml').send('<xml><return_code><![CDATA[FAIL]]></return_code><return_msg><![CDATA[签名或状态错误]]></return_msg></xml>');
      return;
    }
    const order = await VipOrderModel.findByOrderNo(String(notify.out_trade_no || ''));
    if (!order || order.status !== 0) {
      res.type('xml').send('<xml><return_code><![CDATA[SUCCESS]]></return_code><return_msg><![CDATA[OK]]></return_msg></xml>');
      return;
    }
    const plan = await VipPlanModel.findById(order.plan_id);
    const user = await UserModel.findById(order.user_id);
    if (!plan || !user) {
      res.type('xml').send('<xml><return_code><![CDATA[FAIL]]></return_code><return_msg><![CDATA[订单数据异常]]></return_msg></xml>');
      return;
    }
    const expire = calcVipExpire(plan, user.vip_expire_time);
    await VipOrderModel.markPaidByOrderNo(order.order_no, expire, notify.transaction_id);
    await UserModel.setVipExpire(order.user_id, expire);
    await UserModel.addConsumption(order.user_id, Number(order.amount));
    res.type('xml').send('<xml><return_code><![CDATA[SUCCESS]]></return_code><return_msg><![CDATA[OK]]></return_msg></xml>');
  },

  async myOrders(req: Request, res: Response): Promise<void> {
    if (!req.user) {
      fail(res, 401, '未登录');
      return;
    }
    const list = await VipOrderModel.listByUser(req.user.id);
    success(res, list);
  },
};
