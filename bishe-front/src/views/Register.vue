<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { User, Lock, Message, MessageBox } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'

const router = useRouter()
const registerFormRef = ref(null)
const loading = ref(false)

const registerForm = reactive({
  username: '',
  password: '',
  confirmPassword: '',
  email: '',
  agree: true
})

const validatePass = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请再次输入密码'))
  } else if (value !== registerForm.password) {
    callback(new Error('两次输入密码不一致!'))
  } else {
    callback()
  }
}

const registerRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 3, max: 20, message: '长度在 3 到 20 个字符', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, message: '密码不能少于 6 个字符', trigger: 'blur' }
  ],
  confirmPassword: [
    { validator: validatePass, trigger: 'blur' }
  ],
  email: [
    { required: true, message: '请输入邮箱地址', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱地址', trigger: ['blur', 'change'] }
  ]
}

const handleRegister = async () => {
  if (!registerFormRef.value) return
  if (!registerForm.agree) {
    ElMessage.warning('请先同意服务条款')
    return
  }
  
  await registerFormRef.value.validate((valid) => {
    if (valid) {
      loading.value = true
      // 模拟注册
      setTimeout(() => {
        loading.value = false
        ElMessage.success('注册成功，请登录')
        router.push('/login')
      }, 1000)
    }
  })
}
</script>

<template>
  <div class="register-container">
    <div class="register-box">
      <div class="register-left">
        <div class="logo-area">
          <el-icon :size="40" color="#fff"><Promotion /></el-icon>
          <h2>任务执行中心</h2>
        </div>
        <div class="welcome-text">
          <p class="title">开启高效协作</p>
          <p class="sub">加入我们，体验极致的任务追踪与执行效率</p>
        </div>
      </div>
      
      <div class="register-right">
        <div class="form-header">
          <h3>用户注册</h3>
          <p>创建一个新账号以开始使用</p>
        </div>

        <el-form
          ref="registerFormRef"
          :model="registerForm"
          :rules="registerRules"
          class="register-form"
          size="large"
        >
          <el-form-item prop="username">
            <el-input
              v-model="registerForm.username"
              placeholder="设置用户名"
              :prefix-icon="User"
            />
          </el-form-item>

          <el-form-item prop="email">
            <el-input
              v-model="registerForm.email"
              placeholder="电子邮箱"
              :prefix-icon="Message"
            />
          </el-form-item>

          <el-form-item prop="password">
            <el-input
              v-model="registerForm.password"
              type="password"
              placeholder="设置密码"
              :prefix-icon="Lock"
              show-password
            />
          </el-form-item>

          <el-form-item prop="confirmPassword">
            <el-input
              v-model="registerForm.confirmPassword"
              type="password"
              placeholder="确认密码"
              :prefix-icon="Lock"
              show-password
            />
          </el-form-item>

          <div class="form-options">
            <el-checkbox v-model="registerForm.agree">
              我已阅读并同意 <el-link type="primary" :underline="false">《服务条款》</el-link>
            </el-checkbox>
          </div>

          <el-button
            type="primary"
            class="register-btn"
            :loading="loading"
            @click="handleRegister"
          >
            立即注册
          </el-button>

          <div class="login-link">
            已有账号？ <router-link to="/login">返回登录</router-link>
          </div>
        </el-form>
      </div>
    </div>
  </div>
</template>

<style scoped>
.register-container {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f6f0e7;
  padding: 20px;
}

.register-box {
  width: 900px;
  max-width: 100%;
  height: 650px;
  background: #fff;
  border-radius: 20px;
  overflow: hidden;
  display: flex;
  box-shadow: 0 20px 50px rgba(107, 90, 74, 0.15);
}

.register-left {
  flex: 1;
  background: linear-gradient(135deg, #2a9d8f 0%, #264653 100%);
  padding: 40px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  color: #fff;
}

.logo-area {
  display: flex;
  align-items: center;
  gap: 12px;
}

.logo-area h2 {
  margin: 0;
  font-size: 1.2rem;
  letter-spacing: 1px;
}

.welcome-text .title {
  font-size: 2.2rem;
  font-weight: bold;
  margin-bottom: 10px;
}

.welcome-text .sub {
  font-size: 1rem;
  opacity: 0.8;
}

.register-right {
  flex: 1.2;
  padding: 40px 60px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.form-header h3 {
  font-size: 1.8rem;
  margin: 0 0 8px;
  color: #303133;
}

.form-header p {
  color: #909399;
  margin-bottom: 30px;
}

.form-options {
  margin-bottom: 20px;
}

.register-btn {
  width: 100%;
  height: 50px;
  font-size: 1.1rem;
  border-radius: 10px;
  background: #2a9d8f;
  border: none;
}

.register-btn:hover {
  background: #238b7d;
}

.login-link {
  text-align: center;
  margin-top: 20px;
  color: #606266;
  font-size: 0.95rem;
}

.login-link a {
  color: #2a9d8f;
  font-weight: bold;
  text-decoration: none;
}

@media (max-width: 768px) {
  .register-left {
    display: none;
  }
  .register-box {
    width: 450px;
  }
}
</style>