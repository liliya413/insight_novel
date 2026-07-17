<script setup lang="ts">
import { onMounted, ref, shallowRef } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { LineChart, BarChart, PieChart } from 'echarts/charts';
import { TitleComponent, TooltipComponent, LegendComponent, GridComponent } from 'echarts/components';
import VChart from 'vue-echarts';
import dayjs from 'dayjs';
import { dashboardApi } from '@/api/dashboard';
import { formatMoney, formatDateTime } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

use([CanvasRenderer, LineChart, BarChart, PieChart, TitleComponent, TooltipComponent, LegendComponent, GridComponent]);

const stats = ref<Record<string, number>>({
  totalUsers: 0,
  totalBooks: 0,
  totalIncome: 0,
  totalComments: 0,
  weekUsers: 0,
  weekBooks: 0,
  weekIncome: 0,
  weekComments: 0,
});
const trend = ref<Array<{ date: string; count: number }>>([]);
const incomeTrend = ref<Array<{ month: string; amount: number }>>([]);
const userGrowth = ref<Array<{ date: string; count: number }>>([]);
const categoryStats = ref<Array<{ id: number; name: string; book_count: number }>>([]);
const hotBooks = ref<Array<Record<string, unknown>>>([]);
const latestUsers = ref<Array<Record<string, unknown>>>([]);
const pending = ref<Record<string, number>>({});

const trendOption = shallowRef<Record<string, unknown>>({});
const categoryOption = shallowRef<Record<string, unknown>>({});
const incomeOption = shallowRef<Record<string, unknown>>({});
const userGrowthOption = shallowRef<Record<string, unknown>>({});

function buildTrendOption() {
  trendOption.value = {
    grid: { left: 40, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: trend.value.map((i) => dayjs(i.date).format('MM-DD')) },
    yAxis: { type: 'value' },
    series: [{ name: '阅读量', type: 'line', data: trend.value.map((i) => i.count), smooth: true, areaStyle: {} }],
  };
}

function buildCategoryOption() {
  categoryOption.value = {
    tooltip: { trigger: 'item' },
    legend: { bottom: 0 },
    series: [
      {
        name: '分类占比',
        type: 'pie',
        radius: ['40%', '65%'],
        data: categoryStats.value.map((i) => ({ name: i.name, value: i.book_count })),
        label: { formatter: '{b}: {c}' },
      },
    ],
  };
}

function buildIncomeOption() {
  incomeOption.value = {
    grid: { left: 50, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: incomeTrend.value.map((i) => i.month) },
    yAxis: { type: 'value' },
    series: [{ name: '收入', type: 'bar', data: incomeTrend.value.map((i) => Number(i.amount)), itemStyle: { color: '#52c41a' } }],
  };
}

function buildUserGrowthOption() {
  userGrowthOption.value = {
    grid: { left: 40, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: userGrowth.value.map((i) => dayjs(i.date).format('MM-DD')) },
    yAxis: { type: 'value' },
    series: [{ name: '新增用户', type: 'line', data: userGrowth.value.map((i) => i.count), smooth: true }],
  };
}

onMounted(async () => {
  try {
    const [s, t, c, h, l, it, ug, p] = await Promise.all([
      dashboardApi.stats(),
      dashboardApi.trend(),
      dashboardApi.categoryStats(),
      dashboardApi.hotBooks(),
      dashboardApi.latestUsers(),
      dashboardApi.incomeTrend(),
      dashboardApi.userGrowth(),
      dashboardApi.pendingSummary(),
    ]);
    stats.value = s;
    trend.value = t;
    categoryStats.value = c;
    hotBooks.value = h as Array<Record<string, unknown>>;
    latestUsers.value = l as Array<Record<string, unknown>>;
    incomeTrend.value = it;
    userGrowth.value = ug;
    pending.value = p;
    buildTrendOption();
    buildCategoryOption();
    buildIncomeOption();
    buildUserGrowthOption();
  } catch {
    /* ignore */
  }
});
</script>

<template>
  <page-container title="数据概览" description="平台关键指标速览">
    <a-row :gutter="[16, 16]" class="mb-md">
      <a-col :xs="12" :sm="12" :md="6">
        <a-card>
          <a-statistic title="总用户数" :value="stats.totalUsers" />
          <div class="text-secondary">7日新增 +{{ stats.weekUsers }}</div>
        </a-card>
      </a-col>
      <a-col :xs="12" :sm="12" :md="6">
        <a-card>
          <a-statistic title="总作品数" :value="stats.totalBooks" />
          <div class="text-secondary">7日新增 +{{ stats.weekBooks }}</div>
        </a-card>
      </a-col>
      <a-col :xs="12" :sm="12" :md="6">
        <a-card>
          <a-statistic title="总收入(元)" :value="formatMoney(stats.totalIncome)" />
          <div class="text-secondary">7日 +{{ formatMoney(stats.weekIncome) }}</div>
        </a-card>
      </a-col>
      <a-col :xs="12" :sm="12" :md="6">
        <a-card>
          <a-statistic title="总评论数" :value="stats.totalComments" />
          <div class="text-secondary">7日新增 +{{ stats.weekComments }}</div>
        </a-card>
      </a-col>
    </a-row>

    <a-row :gutter="[16, 16]" class="mb-md">
      <a-col :xs="24" :md="16">
        <a-card title="近 30 天阅读趋势">
          <v-chart :option="trendOption" :style="{ height: '300px' }" autoresize />
        </a-card>
      </a-col>
      <a-col :xs="24" :md="8">
        <a-card title="作品分类占比">
          <v-chart :option="categoryOption" :style="{ height: '300px' }" autoresize />
        </a-card>
      </a-col>
    </a-row>

    <a-row :gutter="[16, 16]" class="mb-md">
      <a-col :xs="24" :md="12">
        <a-card title="近 12 月收入趋势">
          <v-chart :option="incomeOption" :style="{ height: '260px' }" autoresize />
        </a-card>
      </a-col>
      <a-col :xs="24" :md="12">
        <a-card title="近 30 天用户增长">
          <v-chart :option="userGrowthOption" :style="{ height: '260px' }" autoresize />
        </a-card>
      </a-col>
    </a-row>

    <a-row :gutter="[16, 16]">
      <a-col :xs="24" :md="12">
        <a-card title="热门小说 TOP5">
          <a-list size="small" :data-source="hotBooks">
            <template #renderItem="{ item, index }: { item: any; index: number }">
              <a-list-item>
                <a-list-item-meta>
                  <template #title>
                    <span class="rank">{{ index + 1 }}.</span>
                    {{ item.title }}
                  </template>
                  <template #description>
                    阅读量 {{ item.view_count }} · {{ item.author_name || '-' }}
                  </template>
                </a-list-item-meta>
              </a-list-item>
            </template>
          </a-list>
        </a-card>
      </a-col>

      <a-col :xs="24" :md="12">
        <a-card title="最新注册用户">
          <a-list size="small" :data-source="latestUsers">
            <template #renderItem="{ item }: { item: any }">
              <a-list-item>
                <a-list-item-meta :title="item.nickname || `用户${item.id}`" :description="formatDateTime(item.created_at)">
                  <template #avatar>
                    <a-avatar :src="item.avatar || undefined">{{ String(item.nickname || 'U').charAt(0) }}</a-avatar>
                  </template>
                </a-list-item-meta>
              </a-list-item>
            </template>
          </a-list>
        </a-card>
      </a-col>
    </a-row>

    <a-row :gutter="[16, 16]" class="mt-md">
      <a-col :xs="24" :md="12">
        <a-card title="待处理事项">
          <a-space wrap>
            <a-tag color="orange">待审评论 {{ pending.pendingComments || 0 }}</a-tag>
            <a-tag color="blue">今日订单 {{ pending.todayOrders || 0 }}</a-tag>
            <a-tag color="green">今日收入 {{ formatMoney(pending.todayIncome || 0) }} 元</a-tag>
            <a-tag color="red">今日退款 {{ pending.todayRefunds || 0 }}</a-tag>
          </a-space>
        </a-card>
      </a-col>
    </a-row>
  </page-container>
</template>

<style scoped lang="scss">
.rank { color: #1890ff; font-weight: 600; margin-right: 4px; }
.mt-md { margin-top: 16px; }
</style>
