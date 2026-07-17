<script setup lang="ts">
import { ref, onMounted } from 'vue';
import { vipApi } from '@/api/index';
import { useUserStore } from '@/store/user';
import { formatDateTime, formatMoney } from '@/utils/format';

// userStore：用户状态仓库，用于判断是否可以进入支付。
const userStore = useUserStore();
// plans：会员套餐列表。
const plans = ref<Array<Record<string, unknown>>>([]);
// status：当前用户会员状态。
const status = ref<{ isVip: boolean; vipExpireTime: string | null } | null>(null);
// selected：当前选中的套餐 ID。
const selected = ref<number | null>(null);

// getPlanBenefits：解析后台套餐权益，兼容斜杠、逗号和换行分隔。
function getPlanBenefits(plan: Record<string, unknown>): string[] {
  const value = String(plan.benefits || '');
  const list = value.split(/[\/,，\n]/).map((item) => item.trim()).filter(Boolean);
  return list.length ? list : ['全站畅读', '专属书签', '离线缓存'];
}

// load：加载套餐列表和用户会员状态。
async function load() {
  plans.value = (await vipApi.plans()) as Array<Record<string, unknown>>;
  if (plans.value.length) selected.value = Number(plans.value[0].id);
  if (userStore.isLoggedIn) {
    try {
      status.value = await vipApi.status();
    } catch {
      status.value = null;
    }
  }
}

// selectPlan：选择会员套餐。
function selectPlan(id: number) {
  selected.value = id;
}

// gotoPay：进入支付页，未登录则先跳转登录。
function gotoPay(planId?: number) {
  const targetPlanId = planId || selected.value;
  if (!targetPlanId) return;
  if (!userStore.isLoggedIn) {
    uni.navigateTo({ url: '/subpkg_user/login/index' });
    return;
  }
  uni.navigateTo({ url: `/subpkg_user/payment/index?planId=${targetPlanId}` });
}

onMounted(() => void load());
</script>

<template>
  <view class="vip">
    <view class="vip__hero">
      <text class="vip__eyebrow">VIP 会员中心</text>
      <text class="vip__title">开通会员享全站畅读</text>
      <text v-if="status?.isVip" class="vip__desc">会员有效期至 {{ formatDateTime(status.vipExpireTime, 'YYYY-MM-DD') }}</text>
      <text v-else class="vip__desc">热门作品、付费章节、阅读权益一次解锁</text>
    </view>

    <view class="vip__plans">
      <view
        v-for="p in plans"
        :key="String(p.id)"
        :class="['vip__plan', selected === Number(p.id) && 'vip__plan--active']"
        @tap="selectPlan(Number(p.id))"
      >
        <view class="vip__plan-head">
          <text class="vip__plan-name">{{ p.name }}</text>
          <text class="vip__plan-origin">￥{{ formatMoney(p.original_price as string) }}</text>
        </view>
        <view class="vip__price-row">
          <text class="vip__symbol">￥</text>
          <text class="vip__price">{{ formatMoney(p.price as string) }}</text>
        </view>
        <view class="vip__benefit-list">
          <text v-for="item in getPlanBenefits(p)" :key="item" class="vip__benefit">○ {{ item }}</text>
        </view>
        <up-button
          text="确认并支付"
          shape="circle"
          :type="selected === Number(p.id) ? 'warning' : 'primary'"
          size="small"
          @click.stop="gotoPay(Number(p.id))"
        />
      </view>
      <up-empty v-if="!plans.length" text="暂无会员套餐" mode="coupon" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.vip {
  min-height: 100vh;
  padding-bottom: 40rpx;
  background: #f6f7fb;
}

.vip__hero {
  padding: 72rpx 30rpx 78rpx;
  background: linear-gradient(135deg, #222b3d, #101722);
}

.vip__eyebrow,
.vip__title,
.vip__desc {
  display: block;
}

.vip__eyebrow {
  color: #f2c980;
  font-size: 28rpx;
  font-weight: 700;
}

.vip__title {
  margin-top: 12rpx;
  color: #fff;
  font-size: 42rpx;
  font-weight: 800;
}

.vip__desc {
  margin-top: 12rpx;
  color: rgba(255, 255, 255, 0.68);
  font-size: 24rpx;
}

.vip__plans {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 18rpx;
  padding: 24rpx;
  margin-top: -44rpx;
}

.vip__plan {
  min-height: 360rpx;
  padding: 24rpx;
  border-radius: 8rpx;
  background: #fff;
  border: 2rpx solid transparent;
  display: flex;
  flex-direction: column;
  gap: 14rpx;
}

.vip__plan--active {
  border-color: #d39b43;
  box-shadow: 0 12rpx 30rpx rgba(23, 29, 41, 0.08);
}

.vip__plan-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  gap: 10rpx;
}

.vip__plan-name {
  color: #2a2f3d;
  font-size: 28rpx;
  font-weight: 700;
}

.vip__plan-origin {
  color: #b0b6c2;
  font-size: 22rpx;
  text-decoration: line-through;
}

.vip__price-row {
  color: #111723;
  font-weight: 800;
}

.vip__symbol {
  font-size: 24rpx;
}

.vip__price {
  font-size: 46rpx;
}

.vip__benefit-list {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 8rpx;
}

.vip__benefit {
  color: #747d8d;
  font-size: 22rpx;
}
</style>
