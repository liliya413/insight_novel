<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { useRouter } from 'vue-router';
import { Modal, message } from 'ant-design-vue';
import { userApi } from '@/api/user';
import { formatDateTime, formatMoney, maskPhone } from '@/utils/format';
import PageContainer from '@/components/PageContainer.vue';
import SearchForm from '@/components/SearchForm.vue';
import ImageUpload from '@/components/ImageUpload.vue';

interface UserRecord {
  id: number;
  nickname: string | null;
  phone: string | null;
  email: string | null;
  avatar: string | null;
  gender: number;
  signature: string | null;
  role: 'reader' | 'author';
  status: number;
  total_consumption: string;
  vip_expire_time: string | null;
  created_at: string;
}

interface UserEditForm {
  nickname: string;
  phone: string;
  email: string;
  avatar: string;
  gender: 0 | 1 | 2;
  signature: string;
  role: 'reader' | 'author';
  status: 0 | 1;
}

// router：用户详情页跳转控制器。
const router = useRouter();
// filter：用户列表筛选条件。
const filter = reactive({ keyword: '', role: undefined as 'reader' | 'author' | undefined, status: undefined as 0 | 1 | undefined });
// list：当前表格展示的用户数据。
const list = ref<UserRecord[]>([]);
// pagination：用户列表分页状态。
const pagination = reactive({ current: 1, pageSize: 10, total: 0 });
// loading：列表加载状态。
const loading = ref(false);
// editVisible：编辑用户弹窗显示状态。
const editVisible = ref(false);
// editLoading：编辑用户保存按钮加载状态。
const editLoading = ref(false);
// editId：当前正在编辑的用户 ID。
const editId = ref<number | null>(null);
// editForm：编辑用户表单数据。
const editForm = reactive<UserEditForm>({
  nickname: '',
  phone: '',
  email: '',
  avatar: '',
  gender: 0,
  signature: '',
  role: 'reader',
  status: 1,
});

// columns：用户表格列配置，操作列加宽以保证按钮一行展示。
const columns = [
  { title: '头像', dataIndex: 'avatar', width: 70 },
  { title: '昵称', dataIndex: 'nickname' },
  { title: '手机号', dataIndex: 'phone', responsive: ['md'] },
  { title: '角色', dataIndex: 'role' },
  { title: '累计消费', dataIndex: 'total_consumption', responsive: ['lg'] },
  { title: 'VIP', dataIndex: 'vip_expire_time', responsive: ['lg'] },
  { title: '注册时间', dataIndex: 'created_at', responsive: ['md'] },
  { title: '状态', dataIndex: 'status', width: 80 },
  { title: '操作', dataIndex: 'action', width: 320 },
];

// fetchList：获取用户列表并刷新分页总数。
async function fetchList() {
  loading.value = true;
  try {
    const res = await userApi.list({ ...filter, current: pagination.current, pageSize: pagination.pageSize });
    list.value = res.list as UserRecord[];
    pagination.total = res.pagination.total;
  } finally {
    loading.value = false;
  }
}

// reset：重置筛选条件并重新加载第一页。
function reset() {
  filter.keyword = '';
  filter.role = undefined;
  filter.status = undefined;
  pagination.current = 1;
  fetchList();
}

// setStatus：启用或禁用指定用户。
async function setStatus(id: number, status: 0 | 1) {
  await userApi.setStatus(id, status);
  message.success('已更新');
  fetchList();
}

// resetPassword：确认后将用户密码重置为默认密码。
async function resetPassword(id: number) {
  Modal.confirm({
    title: '确认重置该用户密码为 123456？',
    onOk: async () => {
      await userApi.resetPassword(id);
      message.success('密码已重置为 123456');
    },
  });
}

// remove：确认后删除指定用户。
function remove(id: number) {
  Modal.confirm({
    title: '确认删除该用户？',
    onOk: async () => {
      await userApi.remove(id);
      message.success('删除成功');
      fetchList();
    },
  });
}

// openEdit：打开编辑弹窗并回填当前用户信息。
function openEdit(record: UserRecord) {
  editId.value = Number(record.id);
  Object.assign(editForm, {
    nickname: record.nickname || '',
    phone: record.phone || '',
    email: record.email || '',
    avatar: record.avatar || '',
    gender: (Number(record.gender || 0) as 0 | 1 | 2),
    signature: record.signature || '',
    role: record.role,
    status: (record.status ? 1 : 0) as 0 | 1,
  });
  editVisible.value = true;
}

// normalizeEmpty：将空字符串转成 null，便于后端清空可选资料字段。
function normalizeEmpty(value?: string | null) {
  return value && value.trim() ? value.trim() : null;
}

// submitEdit：校验并保存用户编辑信息。
async function submitEdit() {
  if (!editId.value) return;
  if (editForm.phone && !/^1\d{10}$/.test(String(editForm.phone))) {
    message.error('手机号格式不正确');
    return;
  }
  editLoading.value = true;
  try {
    await userApi.update(editId.value, {
      nickname: normalizeEmpty(editForm.nickname),
      phone: normalizeEmpty(editForm.phone),
      email: normalizeEmpty(editForm.email),
      avatar: normalizeEmpty(editForm.avatar),
      gender: editForm.gender,
      signature: normalizeEmpty(editForm.signature),
      role: editForm.role,
      status: editForm.status,
    });
    message.success('用户信息已更新');
    editVisible.value = false;
    fetchList();
  } finally {
    editLoading.value = false;
  }
}

onMounted(fetchList);
</script>

<template>
  <page-container title="用户管理">
    <search-form :loading="loading" @search="(pagination.current = 1, fetchList())" @reset="reset">
      <a-form-item label="关键词"><a-input v-model:value="filter.keyword" placeholder="昵称/手机号" allow-clear /></a-form-item>
      <a-form-item label="角色">
        <a-select v-model:value="filter.role" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option value="reader">读者</a-select-option>
          <a-select-option value="author">作者</a-select-option>
        </a-select>
      </a-form-item>
      <a-form-item label="状态">
        <a-select v-model:value="filter.status" placeholder="全部" allow-clear style="width: 120px">
          <a-select-option :value="1">正常</a-select-option>
          <a-select-option :value="0">禁用</a-select-option>
        </a-select>
      </a-form-item>
    </search-form>

    <a-table :columns="columns" :data-source="list" :pagination="false" row-key="id" :loading="loading" :scroll="{ x: 'max-content' }">
      <template #bodyCell="{ column, record }">
        <template v-if="column.dataIndex === 'avatar'">
          <a-avatar :src="record.avatar || undefined">{{ String(record.nickname || 'U').charAt(0) }}</a-avatar>
        </template>
        <template v-else-if="column.dataIndex === 'phone'">{{ maskPhone(record.phone as string) }}</template>
        <template v-else-if="column.dataIndex === 'role'">
          <a-tag :color="record.role === 'author' ? 'purple' : 'blue'">{{ record.role === 'author' ? '作者' : '读者' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'total_consumption'">{{ formatMoney(record.total_consumption as string) }}</template>
        <template v-else-if="column.dataIndex === 'vip_expire_time'">
          <a-tag v-if="record.vip_expire_time && new Date(String(record.vip_expire_time)).getTime() > Date.now()" color="gold">VIP 至 {{ formatDateTime(String(record.vip_expire_time), 'YYYY-MM-DD') }}</a-tag>
          <span v-else class="text-secondary">-</span>
        </template>
        <template v-else-if="column.dataIndex === 'created_at'">{{ formatDateTime(String(record.created_at)) }}</template>
        <template v-else-if="column.dataIndex === 'status'">
          <a-tag :color="record.status ? 'green' : 'red'">{{ record.status ? '正常' : '禁用' }}</a-tag>
        </template>
        <template v-else-if="column.dataIndex === 'action'">
          <a-space :size="4" class="action-space">
            <a-button type="link" size="small" @click="router.push(`/user/detail/${record.id}`)">详情</a-button>
            <a-button type="link" size="small" @click="openEdit(record as UserRecord)">编辑</a-button>
            <a-button v-if="record.status" type="link" size="small" @click="setStatus(Number(record.id), 0)">禁用</a-button>
            <a-button v-else type="link" size="small" @click="setStatus(Number(record.id), 1)">启用</a-button>
            <a-button type="link" size="small" @click="resetPassword(Number(record.id))">重置密码</a-button>
            <a-button type="link" size="small" danger @click="remove(Number(record.id))">删除</a-button>
          </a-space>
        </template>
      </template>
    </a-table>

    <a-pagination
      class="pager"
      v-model:current="pagination.current"
      v-model:page-size="pagination.pageSize"
      :total="pagination.total"
      show-size-changer
      :show-total="(t: number) => `共 ${t} 条`"
      @change="(p: number, ps: number) => { pagination.current = p; pagination.pageSize = ps; fetchList(); }"
    />

    <a-modal
      v-model:open="editVisible"
      title="编辑用户"
      :confirm-loading="editLoading"
      width="640px"
      destroy-on-close
      @ok="submitEdit"
    >
      <a-form class="admin-modal-form" :model="editForm">
        <a-row :gutter="16">
          <a-col :xs="24" :md="8">
            <a-form-item label="头像">
              <image-upload v-model="editForm.avatar" scene="avatar" />
            </a-form-item>
          </a-col>
          <a-col :xs="24" :md="16">
            <a-row :gutter="16">
              <a-col :xs="24" :md="12">
                <a-form-item label="昵称">
                  <a-input v-model:value="editForm.nickname" placeholder="请输入昵称" allow-clear />
                </a-form-item>
              </a-col>
              <a-col :xs="24" :md="12">
                <a-form-item label="手机号">
                  <a-input v-model:value="editForm.phone" placeholder="请输入手机号" allow-clear />
                </a-form-item>
              </a-col>
              <a-col :xs="24" :md="12">
                <a-form-item label="角色">
                  <a-select v-model:value="editForm.role">
                    <a-select-option value="reader">读者</a-select-option>
                    <a-select-option value="author">作者</a-select-option>
                  </a-select>
                </a-form-item>
              </a-col>
              <a-col :xs="24" :md="12">
                <a-form-item label="状态">
                  <a-select v-model:value="editForm.status">
                    <a-select-option :value="1">正常</a-select-option>
                    <a-select-option :value="0">禁用</a-select-option>
                  </a-select>
                </a-form-item>
              </a-col>
            </a-row>
          </a-col>
        </a-row>
        <a-row :gutter="16">
          <a-col :xs="24" :md="12">
            <a-form-item label="邮箱">
              <a-input v-model:value="editForm.email" placeholder="请输入邮箱" allow-clear />
            </a-form-item>
          </a-col>
          <a-col :xs="24" :md="12">
            <a-form-item label="性别">
              <a-select v-model:value="editForm.gender">
                <a-select-option :value="0">未知</a-select-option>
                <a-select-option :value="1">男</a-select-option>
                <a-select-option :value="2">女</a-select-option>
              </a-select>
            </a-form-item>
          </a-col>
        </a-row>
        <a-form-item label="签名">
          <a-textarea v-model:value="editForm.signature" :rows="3" placeholder="请输入签名" allow-clear />
        </a-form-item>
      </a-form>
    </a-modal>
  </page-container>
</template>

<style scoped>
.pager { margin-top: 16px; text-align: right; }
.action-space { white-space: nowrap; flex-wrap: nowrap; }
</style>
