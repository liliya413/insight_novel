<script setup lang="ts">
import { reactive, ref, onMounted } from 'vue';
import { useUserStore } from '@/store/user';
import { userApi } from '@/api/auth';

// userStore：用户状态仓库，用于读取和刷新个人资料。
const userStore = useUserStore();
// form：个人资料编辑表单。
const form = reactive({
  nickname: '',
  avatar: '',
  signature: '',
  email: '',
  gender: 0,
});
// genderOptions：性别选择项。
const genderOptions = ['未知', '男', '女'];
// avatarUploading：头像上传到 COS 时的加载状态。
const avatarUploading = ref(false);

// initProfile：初始化个人资料表单。
async function initProfile() {
  if (userStore.isLoggedIn) {
    await userStore.fetchProfile();
    Object.assign(form, {
      nickname: userStore.userInfo?.nickname || '',
      avatar: userStore.userInfo?.avatar || '',
      signature: userStore.userInfo?.signature || '',
      email: userStore.userInfo?.email || '',
      gender: userStore.userInfo?.gender || 0,
    });
  }
}

// save：保存个人资料。
async function save() {
  // profilePayload：保存按钮只提交文本资料，避免旧头像值覆盖头像上传接口写入的头像。
  const profilePayload = {
    nickname: form.nickname,
    signature: form.signature,
    email: form.email,
    gender: form.gender,
  };
  await userApi.updateProfile(profilePayload);
  await userStore.fetchProfile();
  uni.showToast({ title: '已保存', icon: 'success' });
  setTimeout(() => {
    uni.switchTab({ url: '/pages/user/index' });
  }, 600);
}

// onChooseAvatar：使用微信官方 chooseAvatar 获取头像临时文件，并上传到后端转存 COS。
async function onChooseAvatar(event: { detail?: { avatarUrl?: string } }) {
  if (avatarUploading.value) return;
  const avatarUrl = event.detail?.avatarUrl || '';
  if (!avatarUrl) {
    uni.showToast({ title: '未获取到头像', icon: 'none' });
    return;
  }

  form.avatar = avatarUrl;
  avatarUploading.value = true;
  try {
    const uploadRes = await userApi.uploadAvatar(avatarUrl);
    if (!uploadRes.avatar || !uploadRes.userInfo?.avatar) {
      throw new Error('接口未返回最新头像');
    }
    userStore.setProfile(uploadRes.userInfo);
    form.avatar = uploadRes.avatar;
    uni.showToast({ title: '头像已更新', icon: 'success' });
  } catch (err: unknown) {
    const msg = err instanceof Error ? err.message : '头像上传失败';
    uni.showToast({ title: msg, icon: 'none' });
  } finally {
    avatarUploading.value = false;
  }
}

// handleGenderChange：同步性别选择结果。
function handleGenderChange(e: { detail: { value: string | number } }) {
  form.gender = Number(e.detail.value);
}

onMounted(() => void initProfile());
</script>

<template>
  <view class="profile">
    <view class="profile__card">
      <button class="profile__avatar" open-type="chooseAvatar" @chooseavatar="onChooseAvatar">
        <up-avatar :src="form.avatar" :text="form.avatar ? '' : (form.nickname ? form.nickname.charAt(0) : '+')" size="72" bg-color="#e8f2ff" color="#1677ff" />
        <text class="profile__avatar-tip">{{ avatarUploading ? '上传中...' : '点击更换头像' }}</text>
      </button>

      <view class="profile__field">
        <text class="profile__label">昵称</text>
        <up-input v-model="form.nickname" border="none" placeholder="请输入昵称" />
      </view>

      <view class="profile__field">
        <text class="profile__label">性别</text>
        <picker :value="form.gender" :range="genderOptions" @change="handleGenderChange">
          <view class="profile__picker">{{ genderOptions[form.gender] || '未知' }}</view>
        </picker>
      </view>

      <view class="profile__field">
        <text class="profile__label">签名</text>
        <up-input v-model="form.signature" border="none" placeholder="一句话介绍自己" />
      </view>

      <view class="profile__field">
        <text class="profile__label">邮箱</text>
        <up-input v-model="form.email" border="none" placeholder="选填" />
      </view>
    </view>

    <view class="profile__btn">
      <up-button type="primary" shape="circle" text="保存" @click="save" />
    </view>
  </view>
</template>

<style scoped lang="scss">
.profile {
  min-height: 100vh;
  padding: 24rpx;
  background: #f6f7fb;
}

.profile__card {
  background: #fff;
  border-radius: 8rpx;
  padding: 28rpx;
  box-shadow: 0 8rpx 24rpx rgba(17, 24, 39, 0.03);
}

.profile__avatar {
  width: 100%;
  padding: 28rpx 0 36rpx;
  border: 0;
  border-radius: 0;
  background: transparent;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12rpx;
  line-height: 1;
}

.profile__avatar::after {
  border: 0;
}

.profile__avatar-tip {
  color: #7a8494;
  font-size: 24rpx;
}

.profile__field {
  min-height: 104rpx;
  display: flex;
  align-items: center;
  border-top: 1rpx solid #f0f1f3;
}

.profile__label {
  width: 150rpx;
  color: #5f6775;
  font-size: 28rpx;
  flex-shrink: 0;
}

.profile__picker {
  min-width: 220rpx;
  color: #252933;
  font-size: 28rpx;
}

.profile__btn {
  margin-top: 36rpx;
}
</style>
