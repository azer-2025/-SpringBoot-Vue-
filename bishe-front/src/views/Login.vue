<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { User, Lock, View, Hide, Promotion } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import { login, getCodeImg } from '@/api/login'
import Cookies from 'js-cookie'

const router = useRouter()
const loginFormRef = ref(null)
const loading = ref(false)
const passwordVisible = ref(false)
const captchaEnabled = ref(true)
const codeUrl = ref('')

const loginForm = reactive({
  username: '',
  password: '',
  rememberMe: false,
  code: '',
  uuid: ''
})

const loginRules = {
  username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
  code: [{ required: true, message: '请输入验证码', trigger: 'blur' }]
}

const getCode = () => {
  getCodeImg().then(res => {
    captchaEnabled.value = res.captchaEnabled === undefined ? true : res.captchaEnabled
    if (captchaEnabled.value) {
      codeUrl.value = 'data:image/gif;base64,' + res.img
      loginForm.uuid = res.uuid
    }
  })
}

const handleLogin = async () => {
  if (!loginFormRef.value) return
  
  await loginFormRef.value.validate((valid) => {
    if (valid) {
      loading.value = true
      login(loginForm.username, loginForm.password, loginForm.code, loginForm.uuid).then(res => {
        Cookies.set('Admin-Token', res.token)
        ElMessage.success('登录成功')
        router.push('/')
      }).catch(() => {
        loading.value = false
        if (captchaEnabled.value) {
          getCode()
        }
      })
    }
  })
}

onMounted(() => {
  getCode()
})
</script>

<template>
  <div class="login-container">
    <div class="login-box">
      <div class="login-left">
        <div class="logo-area">
          <el-icon :size="40" color="#fff"><Promotion /></el-icon>
          <h2>任务执行中心</h2>
        </div>
        <div class="welcome-text">
          <p class="title">欢迎回来</p>
          <p class="sub">让每一次交付都清晰可追踪</p>
        </div>
      </div>
      
      <div class="login-right">
        <div class="form-header">
          <h3>账号登录</h3>
          <p>请输入您的账号和密码</p>
        </div>

        <el-form
          ref="loginFormRef"
          :model="loginForm"
          :rules="loginRules"
          class="login-form"
          size="large"
        >
          <el-form-item prop="username">
            <el-input
              v-model="loginForm.username"
              placeholder="用户名 / 手机号"
              :prefix-icon="User"
            />
          </el-form-item>

          <el-form-item prop="password">
            <el-input
              v-model="loginForm.password"
              :type="passwordVisible ? 'text' : 'password'"
              placeholder="密码"
              :prefix-icon="Lock"
            >
              <template #append>
                <el-icon class="cursor-pointer" @click="passwordVisible = !passwordVisible">
                  <component :is="passwordVisible ? View : Hide" />
                </el-icon>
              </template>
            </el-input>
          </el-form-item>

          <el-form-item v-if="captchaEnabled" prop="code">
            <div class="captcha-box">
              <el-input
                v-model="loginForm.code"
                placeholder="验证码"
                style="width: 60%"
                @keyup.enter="handleLogin"
              />
              <div class="login-code">
                <img :src="codeUrl" @click="getCode" class="login-code-img"/>
              </div>
            </div>
          </el-form-item>

          <div class="form-options">
            <el-checkbox v-model="loginForm.rememberMe">记住我</el-checkbox>
            <el-link type="primary" :underline="false">忘记密码？</el-link>
          </div>

          <el-button
            type="primary"
            class="login-btn"
            :loading="loading"
            @click="handleLogin"
          >
            立即登录
          </el-button>

          <div class="register-link">
            还没有账号？ <router-link to="/register">立即注册</router-link>
          </div>
        </el-form>

        <div class="login-footer">
          <span>Copyright © 2026 宠物管理系统. All Rights Reserved.</span>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.login-container {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f6f0e7;
  padding: 20px;
}

.login-box {
  width: 900px;
  max-width: 100%;
  height: 550px;
  background: #fff;
  border-radius: 20px;
  overflow: hidden;
  display: flex;
  box-shadow: 0 20px 50px rgba(107, 90, 74, 0.15);
}

.login-left {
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

.login-right {
  flex: 1.2;
  padding: 50px 60px;
  display: flex;
  flex-direction: column;
  justify-content: center;
}

.form-header h3 {
  font-size: 1.8rem;
  margin: 0 0 10px;
  color: #303133;
}

.form-header p {
  color: #909399;
  margin-bottom: 35px;
}

.captcha-box {
  display: flex;
  align-items: center;
  justify-content: space-between;
  width: 100%;
}

.login-code {
  width: 35%;
  height: 40px;
}

.login-code-img {
  height: 40px;
  cursor: pointer;
  vertical-align: middle;
  border-radius: 4px;
}

.form-options {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 25px;
}

.login-btn {
  width: 100%;
  height: 50px;
  font-size: 1.1rem;
  border-radius: 10px;
  background: #2a9d8f;
  border: none;
}

.login-btn:hover {
  background: #238b7d;
}

.register-link {
  text-align: center;
  margin-top: 25px;
  color: #606266;
  font-size: 0.95rem;
}

.register-link a {
  color: #2a9d8f;
  font-weight: bold;
  text-decoration: none;
}

.login-footer {
  text-align: center;
  margin-top: 40px;
  color: #909399;
  font-size: 0.8rem;
  letter-spacing: 0.5px;
}

.cursor-pointer {
  cursor: pointer;
}

@media (max-width: 768px) {
  .login-left {
    display: none;
  }
  .login-box {
    width: 450px;
  }
}
</style>