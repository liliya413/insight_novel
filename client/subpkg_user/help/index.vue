<script setup lang="ts">
import { reactive, ref } from 'vue';
import { feedbackApi } from '@/api/index';

// helpItems：帮助与反馈页面的常见问题配置。
const helpItems = [
  { title: '阅读进度没有同步？', desc: '请确认已经登录账号，阅读器会在翻页、退出时自动同步进度。' },
  { title: '会员权益没有生效？', desc: '完成支付后可重新进入会员中心刷新会员状态。' },
  { title: '发现章节内容异常？', desc: '可以在下方反馈表单提交问题，我们会在后台处理。' },
];

// form：反馈表单数据。
const form = reactive({
  type: 'bug',
  title: '',
  content: '',
  contact: '',
});
// submitting：反馈提交按钮加载状态。
const submitting = ref(false);

// submitFeedback：提交用户反馈到后端。
async function submitFeedback(): Promise<void> {
  if (!form.title.trim() || !form.content.trim()) {
    uni.showToast({ title: '请填写标题和内容', icon: 'none' });
    return;
  }
  submitting.value = true;
  try {
    await feedbackApi.create({
      type: form.type,
      title: form.title.trim(),
      content: form.content.trim(),
      contact: form.contact.trim() || undefined,
    });
    form.title = '';
    form.content = '';
    form.contact = '';
    uni.showToast({ title: '反馈已提交', icon: 'success' });
  } finally {
    submitting.value = false;
  }
}
</script>

<template>
  <view class="help">
    <view class="help__hero">
      <text class="help__title">帮助与反馈</text>
      <text class="help__desc">阅读、会员、账号相关问题都可以从这里找到入口</text>
    </view>

    <view class="help__group">
      <view v-for="item in helpItems" :key="item.title" class="help__item">
        <text class="help__item-title">{{ item.title }}</text>
        <text class="help__item-desc">{{ item.desc }}</text>
      </view>
    </view>

    <view class="feedback">
      <text class="feedback__title">提交反馈</text>
      <view class="feedback__types">
        <button :class="['feedback__type', form.type === 'bug' && 'feedback__type--active']" @tap="form.type = 'bug'">问题</button>
        <button :class="['feedback__type', form.type === 'advice' && 'feedback__type--active']" @tap="form.type = 'advice'">建议</button>
        <button :class="['feedback__type', form.type === 'content' && 'feedback__type--active']" @tap="form.type = 'content'">内容</button>
      </view>
      <input v-model="form.title" class="feedback__input" placeholder="反馈标题" />
      <textarea v-model="form.content" class="feedback__textarea" placeholder="请描述遇到的问题或建议" />
      <input v-model="form.contact" class="feedback__input" placeholder="联系方式（选填）" />
      <up-button text="提交反馈" type="primary" color="#111827" shape="circle" :loading="submitting" @click="submitFeedback" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.help {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.help__hero {
  padding: 34rpx 28rpx;
  border-radius: 8rpx;
  background: linear-gradient(135deg, #1e2636, #111723);
}

.help__title,
.help__desc {
  display: block;
}

.help__title {
  color: #fff;
  font-size: 34rpx;
  font-weight: 900;
}

.help__desc {
  margin-top: 12rpx;
  color: rgba(255, 255, 255, 0.72);
  font-size: 24rpx;
  line-height: 1.5;
}

.help__group,
.feedback {
  margin-top: 22rpx;
  border-radius: 8rpx;
  background: #fff;
  overflow: hidden;
}

.help__item {
  padding: 26rpx 28rpx;
  border-bottom: 1rpx solid #edf0f5;
}

.help__item:last-child {
  border-bottom: 0;
}

.help__item-title,
.help__item-desc {
  display: block;
}

.help__item-title {
  color: #252933;
  font-size: 28rpx;
  font-weight: 800;
}

.help__item-desc {
  margin-top: 10rpx;
  color: #6b7280;
  font-size: 24rpx;
  line-height: 1.6;
}

.feedback {
  padding: 28rpx;
}

.feedback__title {
  display: block;
  color: #252933;
  font-size: 30rpx;
  font-weight: 900;
}

.feedback__types {
  display: flex;
  gap: 14rpx;
  margin-top: 20rpx;
}

.feedback__type {
  flex: 1;
  height: 62rpx;
  line-height: 62rpx;
  border-radius: 31rpx;
  background: #f4f6f8;
  color: #5f6775;
  font-size: 24rpx;
}

.feedback__type--active {
  background: #111827;
  color: #fff;
}

.feedback__type::after {
  border: 0;
}

.feedback__input,
.feedback__textarea {
  width: 100%;
  box-sizing: border-box;
  margin-top: 18rpx;
  border-radius: 8rpx;
  background: #f6f7fb;
  color: #252933;
  font-size: 25rpx;
}

.feedback__input {
  height: 76rpx;
  padding: 0 20rpx;
}

.feedback__textarea {
  min-height: 180rpx;
  padding: 20rpx;
  line-height: 1.6;
}
</style>
