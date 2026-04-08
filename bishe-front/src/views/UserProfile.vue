<script setup>
import { ref, reactive, onMounted, getCurrentInstance } from 'vue'
import { useRouter } from 'vue-router'
import { 
  User, 
  Message, 
  Iphone, 
  Edit, 
  Lock, 
  Promotion, 
  Back, 
  Collection, 
  Calendar,
  Plus
} from '@element-plus/icons-vue'
import { getUserProfile, updateUserProfile, updateUserPwd, uploadAvatar } from '@/api/system/user'
import { ElMessage } from 'element-plus'
import Cookies from 'js-cookie'

const { proxy } = getCurrentInstance()
const { sys_user_focus } = proxy.useDict('sys_user_focus')
const router = useRouter()
const activeName = ref('info')
const user = ref({})
const roleGroup = ref('')
const postGroup = ref('')
const uploadUrl = ref(import.meta.env.VITE_APP_BASE_API + '/system/user/profile/avatar')
const headers = ref({
  Authorization: 'Bearer ' + Cookies.get('Admin-Token')
})

const infoForm = reactive({
  nickName: '',
  phonenumber: '',
  email: '',
  sex: '',
  focus: [], // 改为数组支持多选
  tags: ''
})

const pwdForm = reactive({
  oldPassword: '',
  newPassword: '',
  confirmPassword: ''
})

const infoRules = {
  nickName: [{ required: true, message: '用户昵称不能为空', trigger: 'blur' }],
  email: [
    { required: true, message: '邮箱地址不能为空', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱地址', trigger: ['blur', 'change'] }
  ],
  phonenumber: [
    { required: true, message: '手机号码不能为空', trigger: 'blur' },
    { pattern: /^1[3|4|5|6|7|8|9][0-9]\d{8}$/, message: '请输入正确的手机号码', trigger: 'blur' }
  ]
}

const pwdRules = {
  oldPassword: [{ required: true, message: '旧密码不能为空', trigger: 'blur' }],
  newPassword: [
    { required: true, message: '新密码不能为空', trigger: 'blur' },
    { min: 6, max: 20, message: '长度在 6 到 20 个字符', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '确认密码不能为空', trigger: 'blur' },
    {
      validator: (rule, value, callback) => {
        if (value !== pwdForm.newPassword) {
          callback(new Error('两次输入的密码不一致'))
        } else {
          callback()
        }
      },
      trigger: 'blur'
    }
  ]
}

const getUser = () => {
  getUserProfile().then(res => {
    console.log('Profile response:', res)
    user.value = res.data
    if (user.value.avatar && !user.value.avatar.startsWith('http')) {
      user.value.avatar = import.meta.env.VITE_APP_BASE_API + user.value.avatar
    }
    roleGroup.value = res.roleGroup
    postGroup.value = res.postGroup
    
    // 初始化表单
    infoForm.nickName = user.value.nickName
    infoForm.phonenumber = user.value.phonenumber
    infoForm.email = user.value.email
    infoForm.sex = user.value.sex
    infoForm.focus = user.value.focus ? user.value.focus.split(',') : []
    infoForm.tags = user.value.tags
  })
}

const handleAvatarSuccess = (res) => {
  if (res.code === 200) {
    ElMessage.success('上传成功')
    getUser()
  } else {
    ElMessage.error(res.msg)
  }
}

const beforeAvatarUpload = (file) => {
  const isJPG = file.type === 'image/jpeg' || file.type === 'image/png'
  const isLt2M = file.size / 1024 / 1024 < 2

  if (!isJPG) {
    ElMessage.error('上传头像图片只能是 JPG/PNG 格式!')
  }
  if (!isLt2M) {
    ElMessage.error('上传头像图片大小不能超过 2MB!')
  }
  return isJPG && isLt2M
}

const submitInfo = () => {
  const postData = { ...infoForm }
  postData.focus = postData.focus.join(',') // 提交时转回字符串
  updateUserProfile(postData).then(res => {
    ElMessage.success('修改成功')
    getUser()
  })
}

const submitPwd = () => {
  updateUserPwd(pwdForm.oldPassword, pwdForm.newPassword).then(res => {
    ElMessage.success('修改成功')
    pwdForm.oldPassword = ''
    pwdForm.newPassword = ''
    pwdForm.confirmPassword = ''
  })
}

onMounted(() => {
  getUser()
})
</script>

<template>
  <div class="profile-container">
    <div class="page-header">
      <el-button @click="router.push('/')" circle>
        <el-icon><Back /></el-icon>
      </el-button>
      <h2>个人中心</h2>
    </div>

    <el-row :gutter="20">
      <el-col :span="8">
        <el-card class="user-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <span>个人信息</span>
            </div>
          </template>
          <div class="user-profile">
            <div class="avatar-box">
              <el-upload
                class="avatar-uploader"
                :action="uploadUrl"
                :headers="headers"
                name="avatarfile"
                :show-file-list="false"
                :on-success="handleAvatarSuccess"
                :before-upload="beforeAvatarUpload"
              >
                <el-avatar v-if="user.avatar" :size="100" :src="user.avatar" />
                <el-avatar v-else :size="100">{{ user.nickName?.charAt(0) || 'U' }}</el-avatar>
                <div class="avatar-hover">
                  <el-icon><Plus /></el-icon>
                </div>
              </el-upload>
            </div>
            <ul class="list-group">
              <li class="list-group-item">
                <el-icon><User /></el-icon> 用户名称
                <div class="pull-right">{{ user.userName }}</div>
              </li>
              <li class="list-group-item">
                <el-icon><Iphone /></el-icon> 手机号码
                <div class="pull-right">{{ user.phonenumber }}</div>
              </li>
              <li class="list-group-item">
                <el-icon><Message /></el-icon> 用户邮箱
                <div class="pull-right">{{ user.email }}</div>
              </li>
              <li class="list-group-item">
                <el-icon><Promotion /></el-icon> 所属部门
                <div class="pull-right" v-if="user.dept">{{ user.dept.deptName }}</div>
              </li>
              <li class="list-group-item">
                <el-icon><Collection /></el-icon> 所属角色
                <div class="pull-right">{{ roleGroup }}</div>
              </li>
              <li class="list-group-item">
                <el-icon><Calendar /></el-icon> 创建日期
                <div class="pull-right">{{ user.createTime }}</div>
              </li>
            </ul>
          </div>
        </el-card>
      </el-col>

      <el-col :span="16">
        <el-card shadow="hover">
          <el-tabs v-model="activeName">
            <el-tab-pane label="基本资料" name="info">
              <el-form ref="infoFormRef" :model="infoForm" :rules="infoRules" label-width="80px">
                <el-form-item label="用户昵称" prop="nickName">
                  <el-input v-model="infoForm.nickName" placeholder="请输入用户昵称" />
                </el-form-item>
                <el-form-item label="手机号码" prop="phonenumber">
                  <el-input v-model="infoForm.phonenumber" placeholder="请输入手机号码" maxlength="11" />
                </el-form-item>
                <el-form-item label="邮箱" prop="email">
                  <el-input v-model="infoForm.email" placeholder="请输入邮箱" maxlength="50" />
                </el-form-item>
                <el-form-item label="关注方向" prop="focus">
                  <el-select v-model="infoForm.focus" multiple placeholder="请选择关注方向" style="width: 100%">
                    <el-option
                      v-for="dict in sys_user_focus"
                      :key="dict.value"
                      :label="dict.label"
                      :value="dict.value"
                    />
                  </el-select>
                </el-form-item>
                <el-form-item label="个性标签" prop="tags">
                  <el-input v-model="infoForm.tags" placeholder="请输入标签，用英文逗号分隔" />
                </el-form-item>
                <el-form-item label="性别">
                  <el-radio-group v-model="infoForm.sex">
                    <el-radio label="0">男</el-radio>
                    <el-radio label="1">女</el-radio>
                  </el-radio-group>
                </el-form-item>
                <el-form-item>
                  <el-button type="primary" @click="submitInfo">保存修改</el-button>
                </el-form-item>
              </el-form>
            </el-tab-pane>
            <el-tab-pane label="修改密码" name="password">
              <el-form ref="pwdFormRef" :model="pwdForm" :rules="pwdRules" label-width="80px">
                <el-form-item label="旧密码" prop="oldPassword">
                  <el-input v-model="pwdForm.oldPassword" placeholder="请输入旧密码" type="password" show-password />
                </el-form-item>
                <el-form-item label="新密码" prop="newPassword">
                  <el-input v-model="pwdForm.newPassword" placeholder="请输入新密码" type="password" show-password />
                </el-form-item>
                <el-form-item label="确认密码" prop="confirmPassword">
                  <el-input v-model="pwdForm.confirmPassword" placeholder="请再次输入新密码" type="password" show-password />
                </el-form-item>
                <el-form-item>
                  <el-button type="primary" @click="submitPwd">重置密码</el-button>
                </el-form-item>
              </el-form>
            </el-tab-pane>
          </el-tabs>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<style scoped>
.profile-container {
  padding: 30px 6vw;
  background: #f6f0e7;
  min-height: 100vh;
}

.page-header {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 30px;
}

.page-header h2 {
  margin: 0;
  font-family: "ZCOOL XiaoWei", serif;
  font-size: 2rem;
}

.user-card {
  border-radius: 15px;
}

.user-profile {
  text-align: center;
}

.avatar-box {
  margin-bottom: 25px;
  position: relative;
  display: inline-block;
}

.avatar-uploader {
  cursor: pointer;
  position: relative;
  border-radius: 50%;
  overflow: hidden;
}

.avatar-hover {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.4);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  font-size: 24px;
  opacity: 0;
  transition: opacity 0.3s;
}

.avatar-uploader:hover .avatar-hover {
  opacity: 1;
}

.list-group {
  padding-left: 0;
  list-style: none;
  text-align: left;
}

.list-group-item {
  border-bottom: 1px solid #f0f0f0;
  padding: 12px 0;
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 0.9rem;
  color: #606266;
}

.list-group-item:last-child {
  border-bottom: none;
}

.pull-right {
  margin-left: auto;
  color: #303133;
  font-weight: 500;
}

.el-tabs {
  padding: 10px;
}
</style>