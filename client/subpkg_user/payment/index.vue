<script setup lang="ts">
import { ref } from 'vue';
import { onLoad } from '@dcloudio/uni-app';
import { vipApi } from '@/api/index';
import { useUserStore } from '@/store/user';
import { formatMoney } from '@/utils/format';

// userStore：用户状态仓库，支付确认后用于刷新会员资料缓存。
const userStore = useUserStore();
// planId：当前购买的套餐 ID。
const planId = ref<number | null>(null);
// orderNo：后端生成的订单号。
const orderNo = ref('');
// amount：当前订单支付金额。
const amount = ref('0');
// paid：支付完成状态。
const paid = ref(false);
// payMethod：当前选择的支付方式。
const payMethod = ref('wechat');
// payMethods：支付方式列表配置。
const payMethods = [
  { key: 'wechat', icon: 'weixin-fill', name: '微信支付', desc: '配置商户后发起真实微信小程序支付' },
  { key: 'mock', icon: 'rmb-circle', name: '开发模拟支付', desc: '仅在后端允许模拟支付时可用' },
];
// CONFIRM_RETRY_COUNT：微信支付后最多轮询订单状态的次数，给支付回调留出确认时间。
const CONFIRM_RETRY_COUNT = 8;
// CONFIRM_RETRY_DELAY：订单状态轮询间隔毫秒数。
const CONFIRM_RETRY_DELAY = 1500;

// init：根据套餐 ID 创建支付订单。
async function init(id: number): Promise<void> {
  planId.value = id;
  const res = await vipApi.createOrder(id, payMethod.value);
  orderNo.value = res.orderNo;
  amount.value = res.amount;
}

// selectMethod：选择支付方式，切换后重新生成订单支付方式。
async function selectMethod(key: string): Promise<void> {
  payMethod.value = key;
  if (planId.value) await init(planId.value);
}

// requestWxPayment：调用小程序微信支付面板。
function requestWxPayment(payment: {
  timeStamp: string;
  nonceStr: string;
  package: string;
  signType: 'MD5';
  paySign: string;
}): Promise<void> {
  return new Promise((resolve, reject) => {
    uni.requestPayment({
      provider: 'wxpay',
      timeStamp: payment.timeStamp,
      nonceStr: payment.nonceStr,
      package: payment.package,
      signType: payment.signType,
      paySign: payment.paySign,
      success: () => resolve(),
      fail: (err) => reject(new Error(err.errMsg || '支付失败')),
    });
  });
}

// sleep：等待指定毫秒数，用于支付状态轮询间隔。
function sleep(ms: number): Promise<void> {
  return new Promise((resolve) => setTimeout(resolve, ms));
}

// refreshUserProfile：刷新用户资料缓存，让“我的”页面能立即展示最新 VIP 状态。
async function refreshUserProfile(): Promise<void> {
  try {
    await userStore.fetchProfile();
  } catch {
    // ignore：资料刷新失败不影响支付结果页跳转，用户页 onShow 会再次拉取。
  }
}

// waitForOrderPaid：按当前订单号轮询后端支付状态，避免微信回调未确认时前端误报成功。
async function waitForOrderPaid(): Promise<boolean> {
  for (let index = 0; index < CONFIRM_RETRY_COUNT; index += 1) {
    const status = await vipApi.orderStatus(orderNo.value);
    if (Number(status.status) === 1) return true;
    await sleep(CONFIRM_RETRY_DELAY);
  }
  return false;
}

// finishPayment：支付确认完成后的统一提示和跳转。
async function finishPayment(): Promise<void> {
  paid.value = true;
  await refreshUserProfile();
  uni.showToast({ title: '支付成功', icon: 'success' });
  setTimeout(() => {
    uni.switchTab({ url: '/pages/user/index' });
  }, 700);
}

// pendingPayment：支付已提交但后端暂未确认时的统一提示和跳转。
function pendingPayment(): void {
  uni.showToast({ title: '支付处理中，请稍后查看', icon: 'none' });
  setTimeout(() => {
    uni.switchTab({ url: '/pages/user/index' });
  }, 900);
}

// pay：发起当前订单支付。
async function pay(): Promise<void> {
  if (!orderNo.value) return;
  uni.showLoading({ title: '支付中' });
  try {
    const result = await vipApi.pay(orderNo.value, payMethod.value);
    if (result.payment) {
      await requestWxPayment(result.payment);
      uni.showLoading({ title: '确认支付结果' });
      const confirmed = await waitForOrderPaid();
      if (confirmed) await finishPayment();
      else pendingPayment();
      return;
    }
    if (result.paid) {
      await finishPayment();
      return;
    }
    uni.showToast({ title: '等待支付结果', icon: 'none' });
  } finally {
    uni.hideLoading();
  }
}

onLoad((opt) => {
  const id = Number(opt?.planId);
  if (id) void init(id);
});
</script>

<template>
  <view class="payment">
    <view class="payment__order">
      <view>
        <text class="payment__label">会员订单</text>
        <text class="payment__order-no">订单号 {{ orderNo || '生成中' }}</text>
      </view>
      <text class="payment__amount">￥{{ formatMoney(amount) }}</text>
    </view>

    <view class="payment__section">
      <text class="payment__section-title">支付方式</text>
      <view
        v-for="item in payMethods"
        :key="item.key"
        class="payment__method"
        @tap="selectMethod(item.key)"
      >
        <up-icon :name="item.icon" size="24" :color="item.key === 'wechat' ? '#28c445' : '#2f7df6'" />
        <view class="payment__method-main">
          <text class="payment__method-name">{{ item.name }}</text>
          <text class="payment__method-desc">{{ item.desc }}</text>
        </view>
        <up-icon :name="payMethod === item.key ? 'checkmark-circle-fill' : 'circle'" size="22" :color="payMethod === item.key ? '#2f7df6' : '#c4cad4'" />
      </view>
    </view>

    <view class="payment__bar">
      <up-button type="primary" shape="circle" :disabled="paid" :text="`立即支付 ￥${formatMoney(amount)}`" @click="pay" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.payment {
  min-height: 100vh;
  padding: 24rpx 24rpx 150rpx;
  background: #f6f7fb;
}

.payment__order,
.payment__section {
  background: #fff;
  border-radius: 8rpx;
  padding: 28rpx;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.payment__order {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.payment__label,
.payment__order-no {
  display: block;
}

.payment__label {
  color: #202431;
  font-size: 30rpx;
  font-weight: 700;
}

.payment__order-no {
  margin-top: 8rpx;
  color: #8d95a3;
  font-size: 22rpx;
}

.payment__amount {
  color: #202431;
  font-size: 36rpx;
  font-weight: 800;
}

.payment__section {
  margin-top: 22rpx;
}

.payment__section-title {
  display: block;
  margin-bottom: 16rpx;
  color: #202431;
  font-size: 30rpx;
  font-weight: 700;
}

.payment__method {
  display: flex;
  align-items: center;
  gap: 18rpx;
  padding: 20rpx 0;
  border-top: 1rpx solid #f0f1f4;
}

.payment__method:first-of-type {
  border-top: none;
}

.payment__method-main {
  flex: 1;
  min-width: 0;
}

.payment__method-name,
.payment__method-desc {
  display: block;
}

.payment__method-name {
  color: #202431;
  font-size: 28rpx;
  font-weight: 600;
}

.payment__method-desc {
  margin-top: 6rpx;
  color: #9199a7;
  font-size: 22rpx;
}

.payment__bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  padding: 16rpx 24rpx;
  background: #fff;
  box-shadow: 0 -10rpx 30rpx rgba(20, 28, 40, 0.06);
}
</style>
