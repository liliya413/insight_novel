import crypto from 'crypto';
import https from 'https';
import { env } from '../config/env';
import { VipOrderRow } from '../models/vipOrder';
import { UserRow } from '../models/user';

// WxPayPrepayResult：返回给小程序 uni.requestPayment 的支付参数。
export interface WxPayPrepayResult {
  timeStamp: string;
  nonceStr: string;
  package: string;
  signType: 'MD5';
  paySign: string;
}

// WxPayNotifyResult：微信支付回调解析后的核心字段。
export interface WxPayNotifyResult {
  return_code?: string;
  result_code?: string;
  out_trade_no?: string;
  transaction_id?: string;
  total_fee?: string;
  sign?: string;
}

// WxPayRuntimeConfig：微信支付运行时配置，允许后台设置覆盖部分环境变量。
export interface WxPayRuntimeConfig {
  appId: string;
  mchId: string;
  apiKey: string;
  notifyUrl: string;
  body: string;
}

// getRuntimeConfig：合并传入配置和环境变量，生成本次支付使用的配置。
function getRuntimeConfig(config?: Partial<WxPayRuntimeConfig>): WxPayRuntimeConfig {
  return {
    appId: config?.appId || env.wx.appId,
    mchId: config?.mchId || env.wxPay.mchId,
    apiKey: config?.apiKey || env.wxPay.apiKey,
    notifyUrl: config?.notifyUrl || env.wxPay.notifyUrl,
    body: config?.body || env.wxPay.body || 'VIP会员',
  };
}

// randomNonce：生成微信支付需要的随机字符串。
function randomNonce(): string {
  return crypto.randomBytes(16).toString('hex');
}

// escapeXml：转义 XML 字段值，避免特殊字符破坏请求体。
function escapeXml(value: unknown): string {
  return String(value ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
    .replace(/'/g, '&apos;');
}

// buildXml：把普通对象转换成微信支付 v2 XML 请求体。
function buildXml(data: Record<string, unknown>): string {
  const body = Object.entries(data)
    .map(([key, value]) => `<${key}>${escapeXml(value)}</${key}>`)
    .join('');
  return `<xml>${body}</xml>`;
}

// parseXml：解析微信支付 v2 返回的简单 XML。
export function parseXml(xml: string): Record<string, string> {
  const result: Record<string, string> = {};
  const pattern = /<([A-Za-z0-9_]+)>(?:<!\[CDATA\[([\s\S]*?)\]\]>|([\s\S]*?))<\/\1>/g;
  let match: RegExpExecArray | null;
  while ((match = pattern.exec(xml))) {
    result[match[1]] = match[2] ?? match[3] ?? '';
  }
  return result;
}

// signWxPay：按微信支付 v2 规则生成 MD5 签名。
function signWxPay(data: Record<string, unknown>, apiKey = env.wxPay.apiKey): string {
  const raw = Object.keys(data)
    .filter((key) => key !== 'sign' && data[key] !== undefined && data[key] !== '')
    .sort()
    .map((key) => `${key}=${data[key]}`)
    .join('&');
  return crypto
    .createHash('md5')
    .update(`${raw}&key=${apiKey}`, 'utf8')
    .digest('hex')
    .toUpperCase();
}

// requestUnifiedOrder：请求微信支付统一下单接口。
function requestUnifiedOrder(xml: string): Promise<Record<string, string>> {
  return new Promise((resolve, reject) => {
    const req = https.request(
      'https://api.mch.weixin.qq.com/pay/unifiedorder',
      {
        method: 'POST',
        headers: {
          'Content-Type': 'text/xml; charset=utf-8',
          'Content-Length': Buffer.byteLength(xml),
        },
        timeout: 15000,
      },
      (resp) => {
        let data = '';
        resp.on('data', (chunk) => { data += chunk; });
        resp.on('end', () => resolve(parseXml(data)));
      }
    );
    req.on('error', reject);
    req.on('timeout', () => {
      req.destroy();
      reject(new Error('微信支付统一下单超时'));
    });
    req.write(xml);
    req.end();
  });
}

// createMiniProgramPay：创建微信小程序支付参数。
export async function createMiniProgramPay(
  order: VipOrderRow,
  user: UserRow,
  clientIp: string,
  config?: Partial<WxPayRuntimeConfig>
): Promise<WxPayPrepayResult> {
  const runtimeConfig = getRuntimeConfig(config);
  if (!runtimeConfig.appId || !runtimeConfig.mchId || !runtimeConfig.apiKey || !runtimeConfig.notifyUrl) {
    throw new Error('微信支付配置不完整');
  }
  if (!user.wx_openid) {
    throw new Error('当前用户缺少微信 openid，请使用微信登录后支付');
  }

  const payload: Record<string, unknown> = {
    appid: runtimeConfig.appId,
    mch_id: runtimeConfig.mchId,
    nonce_str: randomNonce(),
    body: runtimeConfig.body,
    out_trade_no: order.order_no,
    total_fee: Math.round(Number(order.amount) * 100),
    spbill_create_ip: clientIp || '127.0.0.1',
    notify_url: runtimeConfig.notifyUrl,
    trade_type: 'JSAPI',
    openid: user.wx_openid,
  };
  payload.sign = signWxPay(payload, runtimeConfig.apiKey);

  const wxResult = await requestUnifiedOrder(buildXml(payload));
  if (wxResult.return_code !== 'SUCCESS' || wxResult.result_code !== 'SUCCESS') {
    throw new Error(wxResult.err_code_des || wxResult.return_msg || '微信支付统一下单失败');
  }

  const payParams = {
    appId: env.wx.appId,
    timeStamp: String(Math.floor(Date.now() / 1000)),
    nonceStr: randomNonce(),
    package: `prepay_id=${wxResult.prepay_id}`,
    signType: 'MD5' as const,
  };
  return {
    timeStamp: payParams.timeStamp,
    nonceStr: payParams.nonceStr,
    package: payParams.package,
    signType: payParams.signType,
    paySign: signWxPay(payParams, runtimeConfig.apiKey),
  };
}

// verifyNotify：校验微信支付回调签名。
export function verifyNotify(data: WxPayNotifyResult, apiKey = env.wxPay.apiKey): boolean {
  if (!data.sign) return false;
  return signWxPay(data as Record<string, unknown>, apiKey) === data.sign;
}
