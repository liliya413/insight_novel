<script setup lang="ts">
import { computed, onMounted, ref } from 'vue';
import { message } from 'ant-design-vue';
import { settingsApi } from '@/api/banner';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';

// SettingItem：系统设置列表项，承载后端返回的设置字段。
interface SettingItem {
  id: number;
  setting_key: string;
  setting_value: string | null;
  setting_group: string;
  description: string | null;
}

// list：系统设置原始列表数据。
const list = ref<SettingItem[]>([]);
// tab：当前选中的设置分组标签。
const tab = ref<'basic' | 'operation' | 'business' | 'payment'>('basic');
// loading：页面加载状态。
const loading = ref(false);

// grouped：按设置分组聚合后的列表，方便分别渲染不同标签页。
const grouped = computed(() => {
  const map: Record<string, SettingItem[]> = { basic: [], operation: [], business: [], payment: [] };
  for (const item of list.value) {
    const group = item.setting_group || 'basic';
    if (!map[group]) map[group] = [];
    map[group].push(item);
  }
  return map;
});

// siteLogo：当前站点 Logo 的设置项，便于单独做上传控件。
const siteLogo = computed(() => list.value.find((item) => item.setting_key === 'site_logo'));

// switchSettingKeys：需要用开关展示的配置 key。
const switchSettingKeys = ['wx_pay_enabled', 'wx_pay_mock_enabled'];

// paymentPlaceholders：支付配置输入框的占位提示。
const paymentPlaceholders: Record<string, string> = {
  wx_pay_mch_id: '请输入微信支付商户号',
  wx_pay_notify_url: '请输入公网 HTTPS 回调地址，例如 https://example.com/api/vip/wxpay/notify',
};

// isSwitchSetting：判断配置项是否适合用开关控件展示。
function isSwitchSetting(key: string): boolean {
  return switchSettingKeys.includes(key);
}

// toggleSetting：切换 1/0 类型的开关配置值。
function toggleSetting(item: SettingItem, checked: boolean): void {
  item.setting_value = checked ? '1' : '0';
}

// getPaymentPlaceholder：读取支付配置项的输入占位提示。
function getPaymentPlaceholder(item: SettingItem): string {
  return paymentPlaceholders[item.setting_key] || item.setting_key;
}

// fetchList：拉取系统设置列表并同步到本地状态。
async function fetchList() {
  loading.value = true;
  try {
    list.value = (await settingsApi.list()) as SettingItem[];
  } finally {
    loading.value = false;
  }
}

// onSave：将当前设置列表提交给后端保存。
async function onSave() {
  const items = list.value.map((item) => ({
    key: item.setting_key,
    value: String(item.setting_value ?? ''),
  }));
  await settingsApi.update(items);
  message.success('保存成功');
}

// onClearCache：清理系统设置缓存。
async function onClearCache() {
  await settingsApi.clearCache();
  message.success('已清理缓存');
}

onMounted(fetchList);
</script>

<template>
  <page-container title="系统设置">
    <a-tabs v-model:activeKey="tab">
      <a-tab-pane key="basic" tab="基本信息">
        <a-form layout="vertical">
          <a-form-item
            v-for="item in grouped.basic"
            :key="item.setting_key"
            :label="item.description || item.setting_key"
          >
            <image-upload
              v-if="item.setting_key === 'site_logo'"
              :model-value="item.setting_value || ''"
              scene="logo"
              preview
              @update:modelValue="(val) => { item.setting_value = val; }"
            />
            <a-input
              v-else
              v-model:value="item.setting_value"
              :placeholder="item.setting_key"
            />
          </a-form-item>
        </a-form>
      </a-tab-pane>
      <a-tab-pane key="operation" tab="运营配置">
        <a-form layout="vertical">
          <a-form-item
            v-for="item in grouped.operation"
            :key="item.setting_key"
            :label="item.description || item.setting_key"
          >
            <a-textarea
              v-if="['hot_search_keywords', 'home_channels', 'about_us'].includes(item.setting_key)"
              v-model:value="item.setting_value"
              :placeholder="item.setting_key"
              :rows="3"
            />
            <a-input
              v-else
              v-model:value="item.setting_value"
              :placeholder="item.setting_key"
            />
          </a-form-item>
        </a-form>
      </a-tab-pane>
      <a-tab-pane key="business" tab="业务配置">
        <a-form layout="vertical">
          <a-form-item
            v-for="item in grouped.business"
            :key="item.setting_key"
            :label="item.description || item.setting_key"
          >
            <a-input v-model:value="item.setting_value" :placeholder="item.setting_key" />
          </a-form-item>
        </a-form>
      </a-tab-pane>
      <a-tab-pane key="payment" tab="支付配置">
        <a-form layout="vertical">
          <a-form-item
            v-for="item in grouped.payment"
            :key="item.setting_key"
            :label="item.description || item.setting_key"
          >
            <a-switch
              v-if="isSwitchSetting(item.setting_key)"
              :checked="item.setting_value === '1'"
              checked-children="开"
              un-checked-children="关"
              @change="(checked: boolean) => toggleSetting(item, checked)"
            />
            <a-input
              v-else
              v-model:value="item.setting_value"
              :placeholder="getPaymentPlaceholder(item)"
            />
          </a-form-item>
        </a-form>
      </a-tab-pane>
    </a-tabs>

    <a-space class="actions">
      <a-button type="primary" :loading="loading" @click="onSave">保存</a-button>
      <a-button @click="onClearCache">清理缓存</a-button>
    </a-space>
  </page-container>
</template>

<style scoped>
.actions {
  margin-top: 16px;
}
</style>
