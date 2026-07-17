<script setup lang="ts">
import { reactive, ref } from 'vue';
import { message } from 'ant-design-vue';
import { authApi } from '@/api/auth';
import { useUserStore } from '@/store/user';
import PageContainer from '@/components/PageContainer.vue';
import ImageUpload from '@/components/ImageUpload.vue';

const userStore = useUserStore();
const profile = reactive({
  nickname: userStore.adminInfo?.nickname || '',
  avatar: userStore.adminInfo?.avatar || '',
});
const pwd = reactive({ oldPassword: '', newPassword: '', confirm: '' });
const loading = ref(false);

async function saveProfile() {
  await authApi.updateProfile({ ...profile });
  message.success('更新成功');
  await userStore.fetchInfo();
}

async function savePassword() {
  if (!pwd.oldPassword || !pwd.newPassword) { message.error('请填写旧密码与新密码'); return; }
  if (pwd.newPassword !== pwd.confirm) { message.error('两次新密码不一致'); return; }
  loading.value = true;
  try {
    await authApi.updatePassword({ oldPassword: pwd.oldPassword, newPassword: pwd.newPassword });
    message.success('密码修改成功');
    pwd.oldPassword = ''; pwd.newPassword = ''; pwd.confirm = '';
  } finally { loading.value = false; }
}
</script>

<template>
  <page-container title="个人中心">
    <a-tabs>
      <a-tab-pane key="profile" tab="基本信息">
        <a-form layout="vertical" style="max-width: 500px">
          <a-form-item label="头像"><image-upload v-model="profile.avatar" scene="avatar" /></a-form-item>
          <a-form-item label="昵称"><a-input v-model:value="profile.nickname" /></a-form-item>
          <a-form-item><a-button type="primary" @click="saveProfile">保存</a-button></a-form-item>
        </a-form>
      </a-tab-pane>
      <a-tab-pane key="password" tab="修改密码">
        <a-form layout="vertical" style="max-width: 500px">
          <a-form-item label="旧密码"><a-input-password v-model:value="pwd.oldPassword" /></a-form-item>
          <a-form-item label="新密码"><a-input-password v-model:value="pwd.newPassword" /></a-form-item>
          <a-form-item label="确认新密码"><a-input-password v-model:value="pwd.confirm" /></a-form-item>
          <a-form-item><a-button type="primary" :loading="loading" @click="savePassword">修改密码</a-button></a-form-item>
        </a-form>
      </a-tab-pane>
    </a-tabs>
  </page-container>
</template>
