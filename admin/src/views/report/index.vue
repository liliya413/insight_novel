<script setup lang="ts">
import { onMounted, ref, shallowRef } from 'vue';
import { use } from 'echarts/core';
import { CanvasRenderer } from 'echarts/renderers';
import { LineChart, BarChart, PieChart } from 'echarts/charts';
import { TitleComponent, TooltipComponent, LegendComponent, GridComponent } from 'echarts/components';
import VChart from 'vue-echarts';
import dayjs from 'dayjs';
import { reportApi } from '@/api/banner';
import { downloadExcel } from '@/utils/download';
import { formatMoney } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';

use([CanvasRenderer, LineChart, BarChart, PieChart, TitleComponent, TooltipComponent, LegendComponent, GridComponent]);

const tab = ref<'users' | 'content' | 'income'>('users');
const range = ref<[string, string] | null>(null);

const usersData = ref<Record<string, unknown> | null>(null);
const contentData = ref<Record<string, unknown> | null>(null);
const incomeData = ref<Record<string, unknown> | null>(null);

const usersOption = shallowRef<Record<string, unknown>>({});
const contentOption = shallowRef<Record<string, unknown>>({});
const incomeOption = shallowRef<Record<string, unknown>>({});

function rangeParams() {
  return range.value ? { start: range.value[0], end: range.value[1] } : {};
}

async function fetchUsers() {
  usersData.value = (await reportApi.users(rangeParams())) as Record<string, unknown>;
  const reg = (usersData.value.register || []) as Array<{ date: string; count: number }>;
  usersOption.value = {
    grid: { left: 40, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: reg.map((r) => dayjs(r.date).format('MM-DD')) },
    yAxis: { type: 'value' },
    series: [{ name: '注册量', type: 'line', data: reg.map((r) => r.count), smooth: true, areaStyle: {} }],
  };
}

async function fetchContent() {
  contentData.value = (await reportApi.content({})) as Record<string, unknown>;
  const cat = (contentData.value.byCategory || []) as Array<{ name: string; view_count: number }>;
  contentOption.value = {
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: cat.map((i) => i.name) },
    yAxis: { type: 'value' },
    series: [{ name: '阅读量', type: 'bar', data: cat.map((i) => Number(i.view_count)) }],
  };
}

async function fetchIncome() {
  incomeData.value = (await reportApi.income(rangeParams())) as Record<string, unknown>;
  const daily = (incomeData.value.daily || []) as Array<{ date: string; amount: number }>;
  incomeOption.value = {
    grid: { left: 50, right: 20, top: 30, bottom: 30 },
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: daily.map((d) => dayjs(d.date).format('MM-DD')) },
    yAxis: { type: 'value' },
    series: [{ name: '收入', type: 'bar', data: daily.map((d) => Number(d.amount)), itemStyle: { color: '#52c41a' } }],
  };
}

function onTabChange() {
  if (tab.value === 'users') fetchUsers();
  else if (tab.value === 'content') fetchContent();
  else fetchIncome();
}

function onExport() {
  const params = { type: tab.value, ...rangeParams() };
  downloadExcel('/admin/report/export', params, `${tab.value}-${Date.now()}.xlsx`);
}

onMounted(() => {
  fetchUsers();
  fetchContent();
  fetchIncome();
});
</script>

<template>
  <page-container title="数据报表">
    <template #extra>
      <a-space>
        <a-range-picker v-model:value="range" />
        <a-button type="primary" @click="onTabChange">查询</a-button>
        <a-button @click="onExport">导出 Excel</a-button>
      </a-space>
    </template>
    <a-tabs v-model:activeKey="tab" @change="onTabChange">
      <a-tab-pane key="users" tab="用户报表">
        <v-chart :option="usersOption" :style="{ height: '320px' }" autoresize />
        <a-descriptions v-if="usersData" :column="2" bordered class="mt-md">
          <a-descriptions-item label="总用户">{{ (usersData.vipConversion as Record<string, unknown>)?.total }}</a-descriptions-item>
          <a-descriptions-item label="VIP 用户">{{ (usersData.vipConversion as Record<string, unknown>)?.vip }}</a-descriptions-item>
        </a-descriptions>
      </a-tab-pane>
      <a-tab-pane key="content" tab="内容报表">
        <v-chart :option="contentOption" :style="{ height: '320px' }" autoresize />
      </a-tab-pane>
      <a-tab-pane key="income" tab="收入报表">
        <v-chart :option="incomeOption" :style="{ height: '320px' }" autoresize />
        <a-descriptions v-if="incomeData" :column="2" bordered class="mt-md">
          <a-descriptions-item label="退款数">{{ (incomeData.refund as Record<string, unknown>)?.refund_count }}</a-descriptions-item>
          <a-descriptions-item label="退款金额">{{ formatMoney((incomeData.refund as Record<string, unknown>)?.refund_amount as string) }}</a-descriptions-item>
        </a-descriptions>
      </a-tab-pane>
    </a-tabs>
  </page-container>
</template>

<style scoped>.mt-md { margin-top: 16px; }</style>
