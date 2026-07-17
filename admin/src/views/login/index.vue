<script setup lang="ts">
import { computed, nextTick, reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import { message } from 'ant-design-vue';
import {
  CheckCircleOutlined,
  LockOutlined,
  MessageOutlined,
  ReloadOutlined,
  SafetyOutlined,
  UserOutlined,
} from '@ant-design/icons-vue';
import { useUserStore } from '@/store/user';
import request from '@/api/request';
import loginBg from '@/assets/loginbg.png';
import brandLogo from '@/assets/logo.png';

type LoginMode = 'login' | 'register';

interface CaptchaResult {
  captchaId: string;
  code: string;
  expireIn: number;
}

// 路由实例，用于登录成功后跳转后台首页。
const router = useRouter();
// 用户状态仓库，用于保存 token 和管理员信息。
const userStore = useUserStore();
// 当前表单模式：账号登录或账号注册。
const mode = ref<LoginMode>('login');
// 登录/注册按钮的加载状态。
const loading = ref(false);
// 验证码刷新按钮的加载状态。
const captchaLoading = ref(false);
// 后端返回的验证码唯一标识，注册提交时需要带回。
const captchaToken = ref('');
// 后端返回的验证码答案，页面用图片样式展示给用户识别。
const captchaAnswer = ref('');
// 用户输入的图文验证码。
const captchaInput = ref('');

// 登录表单数据。
const loginForm = reactive({
  username: '',
  password: '',
  remember: false,
});

// 注册表单数据，复用管理员表写入普通管理员。
const registerForm = reactive({
  username: '',
  password: '',
  confirmPassword: '',
});

// 左侧功能卖点列表。
const featureList = [
  '多维度数据统计分析',
  '灵活的内容管理系统',
  '高效的用户与权限管理',
  '安全稳定的系统架构',
];

// 当前提交按钮文案。
const submitText = computed(() => (mode.value === 'login' ? '登录' : '注册'));
// 页面展示的验证码字符列表，拆成单个字符避免互相重叠。
const captchaChars = computed(() => (captchaAnswer.value || '----').slice(0, 4).split(''));

// 获取图文验证码，注册接口会校验 captchaId 和 captchaCode。
async function fetchCaptcha(): Promise<void> {
  captchaLoading.value = true;
  try {
    const res = await request.get<unknown, CaptchaResult>('/admin/auth/captcha');
    captchaToken.value = res.captchaId;
    captchaAnswer.value = res.code;
    captchaInput.value = '';
  } finally {
    captchaLoading.value = false;
  }
}

// 切换登录/注册模式，同时保证页面上有可用验证码。
async function switchMode(nextMode: LoginMode): Promise<void> {
  mode.value = nextMode;
  if (nextMode === 'register') {
    clearRegisterForm();
  }
  captchaInput.value = '';
  if (!captchaToken.value) void fetchCaptcha();
  await nextTick();
  if (nextMode === 'register') {
    clearRegisterForm();
    clearRegisterDomInputs();
    window.setTimeout(clearRegisterDomInputs, 80);
    window.setTimeout(clearRegisterDomInputs, 220);
  }
}

// 清空注册表单，避免从登录切换过来时保留旧输入。
function clearRegisterForm(): void {
  registerForm.username = '';
  registerForm.password = '';
  registerForm.confirmPassword = '';
}

// 清理注册表单真实输入框，兜底处理浏览器自动填充带来的残留值。
function clearRegisterDomInputs(): void {
  const registerInputs = document.querySelectorAll<HTMLInputElement>('.register-form-fields input');
  registerInputs.forEach((input) => {
    input.value = '';
    input.dispatchEvent(new Event('input', { bubbles: true }));
    input.dispatchEvent(new Event('change', { bubbles: true }));
  });
  captchaInput.value = '';
}

// 校验用户输入的图文验证码。
function validateCaptchaInput(): boolean {
  if (!captchaInput.value.trim()) {
    message.error('请输入图文验证码');
    return false;
  }
  if (captchaInput.value.trim().toLowerCase() !== captchaAnswer.value.toLowerCase()) {
    message.error('图文验证码错误');
    void fetchCaptcha();
    return false;
  }
  return true;
}

// 提交登录表单。
async function onLogin(): Promise<void> {
  if (!loginForm.username || !loginForm.password) {
    message.error('请输入账号和密码');
    return;
  }
  if (!validateCaptchaInput()) return;
  loading.value = true;
  try {
    await userStore.login({ username: loginForm.username, password: loginForm.password });
    await userStore.fetchInfo();
    message.success('登录成功');
    router.replace('/dashboard');
  } finally {
    loading.value = false;
  }
}

// 提交注册表单，新增账号会写入现有 admins 表。
async function onRegister(): Promise<void> {
  if (!registerForm.username || !registerForm.password || !registerForm.confirmPassword) {
    message.error('请完整填写注册信息');
    return;
  }
  if (registerForm.password.length < 6) {
    message.error('密码至少 6 位');
    return;
  }
  if (registerForm.password !== registerForm.confirmPassword) {
    message.error('两次密码不一致');
    return;
  }
  if (!captchaToken.value || !validateCaptchaInput()) return;

  loading.value = true;
  try {
    await request.post('/admin/auth/register', {
      username: registerForm.username,
      password: registerForm.password,
      captchaId: captchaToken.value,
      captchaCode: captchaInput.value,
    });
    message.success('注册成功，请登录');
    mode.value = 'login';
    clearRegisterForm();
    await fetchCaptcha();
  } finally {
    loading.value = false;
  }
}

// 根据当前模式提交登录或注册。
async function onSubmit(): Promise<void> {
  if (mode.value === 'login') {
    await onLogin();
    return;
  }
  await onRegister();
}

// 页面初始化时加载一次验证码。
void fetchCaptcha();
</script>

<template>
  <div class="login-page">
    <div class="login-shell">
      <section class="login-hero">
        <img class="brand-logo" :src="brandLogo" alt="星见小说后台管理系统" />

        <div class="hero-copy">
          <h1>高效管理，轻松运营</h1>
          <p>全面的数据统计与可视化分析，助力业务增长</p>
          <ul>
            <li v-for="item in featureList" :key="item">
              <CheckCircleOutlined />
              <span>{{ item }}</span>
            </li>
          </ul>
        </div>

        <img class="hero-illustration" :src="loginBg" alt="后台数据管理插画" />
        <div class="copyright">© 2024 星见小说后台管理系统 · 保留所有权利</div>
      </section>

      <section class="login-form-panel">
        <div class="form-wrap">
          <div class="mode-tabs">
            <button
              type="button"
              class="mode-tab"
              :class="{ active: mode === 'login' }"
              @click="switchMode('login')"
            >
              账号登录
            </button>
            <button
              type="button"
              class="mode-tab"
              :class="{ active: mode === 'register' }"
              @click="switchMode('register')"
            >
              账号注册
            </button>
          </div>

          <a-form layout="vertical" class="auth-form" @submit.prevent="onSubmit">
            <template v-if="mode === 'login'">
              <a-form-item>
                <a-input
                  v-model:value="loginForm.username"
                  size="large"
                  placeholder="请输入用户名/邮箱"
                  name="login_username"
                  autocomplete="username"
                  allow-clear
                >
                  <template #prefix><UserOutlined /></template>
                </a-input>
              </a-form-item>
              <a-form-item>
                <a-input-password
                  v-model:value="loginForm.password"
                  size="large"
                  placeholder="请输入密码"
                  name="login_password"
                  autocomplete="current-password"
                >
                  <template #prefix><LockOutlined /></template>
                </a-input-password>
              </a-form-item>
              <a-form-item>
                <div class="captcha-row">
                <a-input
                  v-model:value="captchaInput"
                  size="large"
                  placeholder="请输入图文验证码"
                  name="login_captcha"
                  autocomplete="off"
                >
                    <template #prefix><SafetyOutlined /></template>
                  </a-input>
                  <button type="button" class="captcha-card" @click="fetchCaptcha">
                    <span class="captcha-code">
                      <span v-for="(char, index) in captchaChars" :key="`${char}-${index}`" class="captcha-char">
                        {{ char }}
                      </span>
                    </span>
                    <ReloadOutlined :spin="captchaLoading" />
                  </button>
                </div>
              </a-form-item>
              <div class="extra-row">
                <a-checkbox v-model:checked="loginForm.remember">记住我</a-checkbox>
                <a-button type="link" class="link-btn">忘记密码?</a-button>
              </div>
              <a-button type="primary" size="large" html-type="submit" block :loading="loading">
                {{ submitText }}
              </a-button>

              <div class="other-login">
                <div class="divider-text"><span>其他登录方式</span></div>
                <button type="button" class="message-login" aria-label="验证码登录">
                  <MessageOutlined />
                </button>
                <span>验证码登录</span>
              </div>
            </template>

            <template v-else>
              <div class="register-form-fields">
                <a-form-item>
                  <a-input
                    v-model:value="registerForm.username"
                    size="large"
                    placeholder="请输入用户名"
                    name="register_username_empty"
                    autocomplete="off"
                  >
                    <template #prefix><UserOutlined /></template>
                  </a-input>
                </a-form-item>
                <a-form-item>
                  <a-input-password
                    v-model:value="registerForm.password"
                    size="large"
                    placeholder="请输入密码"
                    name="register_password_new"
                    autocomplete="new-password"
                  >
                    <template #prefix><LockOutlined /></template>
                  </a-input-password>
                </a-form-item>
                <a-form-item>
                  <a-input-password
                    v-model:value="registerForm.confirmPassword"
                    size="large"
                    placeholder="请确认密码"
                    name="register_confirm_password_new"
                    autocomplete="new-password"
                  >
                    <template #prefix><LockOutlined /></template>
                  </a-input-password>
                </a-form-item>
                <a-form-item>
                  <div class="captcha-row">
                    <a-input
                      v-model:value="captchaInput"
                      size="large"
                      placeholder="请输入图文验证码"
                      name="register_captcha"
                      autocomplete="off"
                    >
                      <template #prefix><SafetyOutlined /></template>
                    </a-input>
                    <button type="button" class="captcha-card" @click="fetchCaptcha">
                      <span class="captcha-code">
                        <span v-for="(char, index) in captchaChars" :key="`${char}-${index}`" class="captcha-char">
                          {{ char }}
                        </span>
                      </span>
                      <ReloadOutlined :spin="captchaLoading" />
                    </button>
                  </div>
                </a-form-item>
                <a-button type="primary" size="large" html-type="submit" block :loading="loading">
                  {{ submitText }}
                </a-button>
              </div>
            </template>
          </a-form>

          <div class="switch-footer">
            <span>{{ mode === 'login' ? '还没有账号？' : '已有账号？' }}</span>
            <a-button type="link" class="switch-link" @click="switchMode(mode === 'login' ? 'register' : 'login')">
              {{ mode === 'login' ? '立即注册' : '返回登录' }}
            </a-button>
          </div>
        </div>
      </section>
    </div>
  </div>
</template>

<style scoped lang="scss">
@use '@/styles/variables.scss' as *;

.login-page {
  width: 100vw;
  min-height: 100vh;
  overflow: hidden;
  background:
    radial-gradient(circle at 18% 18%, rgba(22, 119, 255, 0.06), transparent 30%),
    radial-gradient(circle at 82% 16%, rgba(22, 119, 255, 0.05), transparent 28%),
    linear-gradient(180deg, #f6f9ff 0%, #eef4fb 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 18px;
}

.login-shell {
  width: min(1360px, calc(100vw - 36px));
  height: min(860px, calc(100vh - 36px));
  min-height: 0;
  background: rgba(255, 255, 255, 0.98);
  border: 1px solid rgba(219, 228, 240, 0.9);
  border-radius: 18px;
  box-shadow:
    0 24px 80px rgba(31, 79, 148, 0.08),
    0 1px 0 rgba(255, 255, 255, 0.8) inset;
  display: grid;
  grid-template-columns: 43% 57%;
  overflow: hidden;
}

.login-hero {
  position: relative;
  padding: 68px 70px 58px;
  display: flex;
  flex-direction: column;
  background:
    linear-gradient(135deg, rgba(248, 251, 255, 0.98) 0%, rgba(243, 247, 253, 0.98) 100%);
}

.brand-logo {
  width: 254px;
  height: auto;
  display: block;
}

.hero-copy {
  margin-top: 76px;
}

.hero-copy h1 {
  margin: 0;
  color: #071936;
  font-size: 29px;
  line-height: 1.22;
  font-weight: 800;
  letter-spacing: -0.02em;
}

.hero-copy p {
  margin: 14px 0 36px;
  color: #61718a;
  font-size: 15px;
  line-height: 1.6;
}

.hero-copy ul {
  display: grid;
  gap: 20px;
  padding: 0;
  margin: 0;
  list-style: none;
}

.hero-copy li {
  display: flex;
  align-items: center;
  gap: 12px;
  color: #4d5d76;
  font-size: 15px;
}

.hero-copy :deep(svg) {
  color: #1677ff;
  font-size: 17px;
}

.hero-illustration {
  width: min(460px, 100%);
  margin: 28px auto 0;
  object-fit: contain;
  filter: drop-shadow(0 18px 34px rgba(22, 119, 255, 0.1));
}

.copyright {
  margin-top: auto;
  text-align: center;
  color: #66758d;
  font-size: 14px;
}

.login-form-panel {
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 48px 72px;
  background: rgba(255, 255, 255, 0.86);
  backdrop-filter: blur(10px);
}

.form-wrap {
  width: min(470px, 100%);
}

.mode-tabs {
  display: grid;
  grid-template-columns: 1fr 1fr;
  border-bottom: 1px solid #e2e8f3;
  margin-bottom: 28px;
}

.mode-tab {
  position: relative;
  height: 40px;
  border: 0;
  background: transparent;
  color: #64748b;
  font-size: 15px;
  font-weight: 500;
  cursor: pointer;
}

.mode-tab.active {
  color: #1677ff;
  font-weight: 700;
}

.mode-tab.active::after {
  content: '';
  position: absolute;
  left: 0;
  right: 0;
  bottom: -1px;
  width: 134px;
  height: 3px;
  margin: auto;
  border-radius: 999px;
  background: #1677ff;
}

.auth-form {
  margin: 0;
}

.captcha-row {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 186px;
  gap: 12px;
  align-items: center;
}

.captcha-card {
  height: 50px;
  border: 0;
  background: transparent;
  display: grid;
  grid-template-columns: 136px 1fr;
  align-items: center;
  gap: 12px;
  padding: 0;
  color: #30415f;
  cursor: pointer;
}

.captcha-code {
  height: 50px;
  border-radius: 10px;
  border: 1px solid #edf2fb;
  background:
    radial-gradient(circle at 14px 16px, rgba(90, 116, 255, 0.2) 0 1px, transparent 2px),
    radial-gradient(circle at 92px 34px, rgba(90, 116, 255, 0.16) 0 1px, transparent 2px),
    linear-gradient(135deg, #fbfcff 0%, #f2f6ff 100%);
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  align-items: center;
  justify-content: center;
  gap: 6px;
  padding: 0 12px;
  user-select: none;
}

.captcha-char {
  color: #25108a;
  font-family: Arial, Helvetica, sans-serif;
  font-size: 24px;
  font-weight: 800;
  line-height: 1;
  text-align: center;
  transform: rotate(-3deg);
}

.captcha-char:nth-child(even) {
  transform: rotate(4deg);
}

.captcha-card :deep(svg) {
  font-size: 19px;
}

.extra-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 2px 0 26px;
  color: #5f6f89;
}

.link-btn,
.switch-link {
  padding: 0;
  font-weight: 600;
}

.other-login {
  margin-top: 30px;
  display: grid;
  justify-items: center;
  gap: 10px;
  color: #6b778d;
  font-size: 13px;
}

.divider-text {
  width: 100%;
  display: flex;
  align-items: center;
  gap: 36px;
}

.divider-text::before,
.divider-text::after {
  content: '';
  flex: 1;
  height: 1px;
  background: #dfe6f1;
}

.message-login {
  width: 56px;
  height: 56px;
  border: 0;
  border-radius: 50%;
  background: #f0f5ff;
  color: #1677ff;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
}

.message-login :deep(svg) {
  font-size: 24px;
}

.switch-footer {
  margin-top: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  color: #5f6f89;
  font-size: 15px;
}

.login-page :deep(.ant-form-item) {
  margin-bottom: 18px;
}

.login-page :deep(.ant-input-affix-wrapper) {
  height: 50px;
  background: #fff;
  border-color: #dbe4f1;
  border-radius: 10px;
  padding: 0 16px;
  box-shadow: none;
}

.login-page :deep(.ant-input-affix-wrapper-focused),
.login-page :deep(.ant-input-affix-wrapper:hover) {
  border-color: #1677ff;
}

.login-page :deep(.ant-input-prefix) {
  margin-right: 14px;
  color: #435573;
  font-size: 17px;
}

.login-page :deep(.ant-input) {
  background: transparent !important;
  color: #17233c;
  font-size: 14px;
}

.login-page :deep(input:-webkit-autofill),
.login-page :deep(input:-webkit-autofill:hover),
.login-page :deep(input:-webkit-autofill:focus),
.login-page :deep(input:-webkit-autofill:active) {
  box-shadow: 0 0 0 1000px #fff inset !important;
  -webkit-box-shadow: 0 0 0 1000px #fff inset !important;
  -webkit-text-fill-color: #17233c !important;
  caret-color: #17233c;
  transition: background-color 9999s ease-in-out 0s;
}

.login-page :deep(.ant-input::placeholder) {
  color: #98a6bb;
}

.login-page :deep(.ant-checkbox-inner) {
  width: 16px;
  height: 16px;
  border-radius: 4px;
}

.login-page :deep(.ant-btn-primary) {
  height: 50px;
  border-radius: 10px;
  background: #1677ff;
  box-shadow: 0 10px 24px rgba(22, 119, 255, 0.24);
  font-size: 16px;
  font-weight: 700;
}

@media (max-width: 1100px) {
  .login-page {
    overflow: auto;
    padding: 12px;
  }

  .login-shell {
    height: auto;
    min-height: auto;
    grid-template-columns: 1fr;
  }

  .login-hero {
    padding: 42px 32px 34px;
  }

  .hero-copy {
    margin-top: 36px;
  }

  .hero-illustration {
    width: min(420px, 90%);
  }

  .login-form-panel {
    padding: 42px 32px;
  }
}

@media (max-height: 760px) and (min-width: 1101px) {
  .login-hero {
    padding: 40px 54px 32px;
  }

  .brand-logo {
    width: 228px;
  }

  .hero-copy {
    margin-top: 40px;
  }

  .hero-copy h1 {
    font-size: 26px;
  }

  .hero-copy p {
    margin: 10px 0 18px;
  }

  .hero-copy ul {
    gap: 12px;
  }

  .hero-illustration {
    width: 340px;
    margin-top: 12px;
  }

  .copyright {
    font-size: 12px;
  }

  .login-form-panel {
    padding: 40px 62px;
  }

  .mode-tabs {
    margin-bottom: 24px;
  }

  .login-page :deep(.ant-form-item) {
    margin-bottom: 16px;
  }

  .login-page :deep(.ant-input-affix-wrapper),
  .captcha-card,
  .captcha-code,
  .login-page :deep(.ant-btn-primary) {
    height: 50px;
  }

  .extra-row {
    margin: 0 0 20px;
  }

  .other-login {
    margin-top: 24px;
    gap: 8px;
  }

  .message-login {
    width: 52px;
    height: 52px;
  }

  .switch-footer {
    margin-top: 20px;
  }
}

@media (max-width: 640px) {
  .brand-logo {
    width: 230px;
  }

  .hero-copy h1 {
    font-size: 25px;
  }

  .captcha-row {
    grid-template-columns: 1fr;
  }

  .captcha-card {
    width: 100%;
    grid-template-columns: 1fr 40px;
  }
}
</style>
