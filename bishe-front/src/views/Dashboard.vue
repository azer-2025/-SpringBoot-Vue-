<script setup>
import { ref, onMounted, getCurrentInstance, computed } from 'vue'
import { useRouter } from 'vue-router'
import { 
  User, 
  Files, 
  Calendar, 
  TrendCharts, 
  Collection, 
  Timer, 
  Check, 
  InfoFilled, 
  Promotion,
  Document,
  ArrowDown
} from '@element-plus/icons-vue'
import { getInfo, logout } from '@/api/login'
import { listTask, getPersonalSummary, listAbility, getTaskConfig, submitTask } from '@/api/task'
import Cookies from 'js-cookie'
import { ElMessage, ElMessageBox } from 'element-plus'

const activeTab = ref('todo')

const { proxy } = getCurrentInstance()

const { sys_user_focus } = proxy.useDict('sys_user_focus')

const { biz_task_type, biz_task_priority, biz_task_status } = proxy.useDict('biz_task_type', 'biz_task_priority', 'biz_task_status')

const router = useRouter()
const soonHours = ref(24) 

const user = ref({
  userId: '',
  name: '',
  avatar: '',
  role: '',
  focusRaw: '',
  tags: [],
  contact: '',
  dept: '',
  employeeId: ''
})

const userFocusLabel = computed(() => {
  return proxy.selectDictLabels(sys_user_focus.value, user.value.focusRaw, ' · ') || '未设置关注方向'
})

const fetchUserInfo = () => {
  getInfo().then(res => {
    console.log('User info response:', res)
    const sysUser = res.user
    user.value = {
      userId: sysUser.userId,
      name: sysUser.nickName || sysUser.userName,
      avatar: sysUser.avatar ? (sysUser.avatar.startsWith('http') ? sysUser.avatar : import.meta.env.VITE_APP_BASE_API + sysUser.avatar) : '',
      role: res.roles && res.roles.length > 0 ? res.roles[0] : '普通员工',
      focusRaw: sysUser.focus,
      tags: sysUser.tags ? sysUser.tags.split(',') : [],
      contact: sysUser.phonenumber || sysUser.email || '未完善联系方式',
      dept: sysUser.dept?.deptName || '无部门',
      employeeId: 'EMP' + String(sysUser.userId).padStart(5, '0')
    }
    // 获取到用户信息后再获取其他数据
    fetchSummaryData()
    fetchTaskData()
    fetchCapabilityData()
  })
}

onMounted(() => {
  fetchUserInfo()
  // 获取任务时效配置
  getTaskConfig().then(res => {
    soonHours.value = res.data?.soonHours || 24
  })
})

const capability = ref({
  text: '系统正在分析你的近期任务表现...',
  tags: []
})

const fetchCapabilityData = () => {
  listAbility().then(res => {
    const data = res.data || []
    // 找到当前用户的能力画像 (user.value.id 已在 fetchUserInfo 中设置)
    const myAbility = data.find(item => Number(item.userId) === Number(user.value.userId))
    if (myAbility) {
      capability.value.text = `在近期任务中，你表现出较强的“${myAbility.bestTypeLabel || '综合'}”能力，平均分 ${myAbility.avgScore || 0}。`
      capability.value.tags = myAbility.bestTypeLabel ? [`擅长${myAbility.bestTypeLabel}`, '高评分', '稳定交付'] : ['稳定交付']
    } else {
      capability.value.text = '近期任务数据较少，系统将随着你的任务完成度提升逐步完善能力画像。'
      capability.value.tags = ['任务起步']
    }
  })
}

const quickStats = ref([
  { label: '待办任务', value: 0, trend: '-', type: 'danger' },
  { label: '即将到期', value: 0, trend: '-', type: 'warning' },
  { label: '已完成', value: 0, trend: '-', type: 'success' },
  { label: '历史总量', value: 0, trend: '-', type: 'primary' },
])

const todoTasks = ref([])
const statusTasks = ref([])
const historyTasks = ref([])
const focusTips = ref([])
const deptStats = ref([])

const fetchSummaryData = () => {
  getPersonalSummary().then(res => {
    console.log('Personal summary response:', res)
    const data = res.data || {}
    const total = data.total || 0
    // ... (quickStats logic)
    quickStats.value[0].value = data.pending || 0
    quickStats.value[0].trend = data.overdue > 0 ? `逾期 ${data.overdue}` : '正常'
    quickStats.value[1].value = data.dueSoon || 0
    quickStats.value[1].trend = `${soonHours.value}h`
    quickStats.value[2].value = data.completed || 0
    quickStats.value[2].trend = total > 0 ? `${Math.round(data.completed / total * 100)}%` : '0%'
    quickStats.value[3].value = total
    quickStats.value[3].trend = '记录'
    
    // 处理部门树状统计数据
    if (data.deptStats) {
      deptStats.value = proxy.handleTree(data.deptStats, "deptId")
    }
    
    // 生成时效提醒
    const tips = []
    if (data.dueSoon > 0) {
      tips.push({ text: `你有 ${data.dueSoon} 项任务即将到期，请优先处理。`, type: 'warning' })
    }
    if (data.overdue > 0) {
      tips.push({ text: `你有 ${data.overdue} 项任务已逾期，请立即跟进！`, type: 'error' })
    }
    if (tips.length === 0) {
      tips.push({ text: '本周任务推进顺利，保持当前节奏。', type: 'success' })
    }
    focusTips.value = tips
  })
}

const fetchTaskData = () => {
  // 待办任务
  listTask({ params: { notFinished: '1' } }).then(res => {
    todoTasks.value = res.rows.map(item => ({
      title: item.taskName,
      category: proxy.selectDictLabel(biz_task_type.value, item.taskType),
      deadline: item.dueTime,
      priority: proxy.selectDictLabel(biz_task_priority.value, item.priority),
      progress: item.progress || 0,
      status: item.timeStatus === 'overdue' ? 'danger' : (item.timeStatus === 'soon' ? 'warning' : 'success'),
    }))
  })

  // 任务状态 (所有进行中)
  listTask({ status: '1' }).then(res => {
    statusTasks.value = res.rows.map(item => ({
      title: item.taskName,
      status: proxy.selectDictLabel(biz_task_status.value, item.status),
      deadline: item.dueTime,
      progress: item.progress || 0,
      type: item.timeStatus === 'overdue' ? 'danger' : (item.timeStatus === 'soon' ? 'warning' : 'success'),
    }))
  })

  // 历史记录 (已完成)
  listTask({ status: '3' }).then(res => {
    historyTasks.value = res.rows.map(item => ({
      title: item.taskName,
      category: proxy.selectDictLabel(biz_task_type.value, item.taskType),
      finishedAt: item.updateTime || item.createTime,
      score: item.score || 0,
      feedback: item.remark || '暂无评价',
      type: 'success',
    }))
  })
}

const handleSort = (command) => {
  if (command === 'priority') {
    const map = { '高': 3, '中': 2, '低': 1 }
    todoTasks.value.sort((a, b) => map[b.priority] - map[a.priority])
    ElMessage.success('按优先级排序完成')
  } else if (command === 'deadline') {
    todoTasks.value.sort((a, b) => new Date(a.deadline) - new Date(b.deadline))
    ElMessage.success('按截止时间排序完成')
  } else if (command === 'progress') {
    todoTasks.value.sort((a, b) => b.progress - a.progress)
    ElMessage.success('按进度排序完成')
  }
}

const handleSync = () => {
  ElMessage.warning('正在同步服务器任务...')
  fetchSummaryData()
  fetchTaskData()
  setTimeout(() => {
    ElMessage.success('任务同步成功')
  }, 500)
}

const handleReport = () => {
  ElMessageBox.confirm('是否将当前所有进行中任务生成日报并报备？', '操作确认', {
    confirmButtonText: '确定报备',
    cancelButtonText: '取消',
    type: 'info'
  }).then(() => {
    // 获取当前进行中的任务列表 (status: 1)
    listTask({ status: '1' }).then(res => {
      const inProgressTasks = res.rows || []
      if (inProgressTasks.length === 0) {
        ElMessage.warning('当前暂无进行中的任务可报备')
        return
      }
      
      proxy.$modal.loading('正在提交报备...')
      // 批量提交审核
      const promises = inProgressTasks.map(task => submitTask(task.taskId))
      
      Promise.all(promises).then(() => {
        proxy.$modal.closeLoading()
        ElMessage.success('报备任务已提交至审核队列')
        // 刷新数据
        fetchSummaryData()
        fetchTaskData()
      }).catch(() => {
        proxy.$modal.closeLoading()
      })
    })
  })
}

const showWeekly = () => ElMessage.info('周报功能模块正在开发中')
const showMessages = () => ElMessage.info('当前暂无未读系统消息')

const handleExportHistory = () => {
  proxy.$modal.confirm('是否确认导出所有历史任务记录？').then(() => {
    proxy.download('/task/task/export', {
      status: '3' // 仅导出已完成的历史记录
    }, `history_tasks_${new Date().getTime()}.xlsx`)
  })
}

const handleLogout = () => {
  ElMessageBox.confirm('确定注销并退出系统吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    logout().then(() => {
      Cookies.remove('Admin-Token')
      router.push('/login')
    }).catch(() => {
      // 接口失败也强制退出
      Cookies.remove('Admin-Token')
      router.push('/login')
    })
  }).catch(() => {})
}
</script>

<template>
  <div class="common-layout">
    <el-container class="app-container">
      <el-header height="auto" class="app-header">
        <el-row :gutter="20" align="middle">
          <el-col :span="14">
            <div class="hero-content">
              <div class="eyebrow">
                <el-tag size="small" effect="dark" round>员工端 · 任务执行中心</el-tag>
              </div>
              <h1 class="hero-title">让每一次交付都清晰可追踪</h1>
              <p class="hero-sub">面向一线执行人的轻量化工作台，聚焦待办推进、时效预警与个人能力画像。</p>
              <div class="hero-actions">
                <el-button type="primary" size="large" round @click="activeTab = 'todo'">
                  <el-icon><Files /></el-icon> 查看待办
                </el-button>
                <el-button size="large" round plain @click="activeTab = 'status'">
                  <el-icon><Calendar /></el-icon> 任务状态
                </el-button>
                <el-button size="large" round type="info" plain @click="handleLogout">
                  <el-icon><User /></el-icon> 退出登录
                </el-button>
              </div>
            </div>
          </el-col>
          <el-col :span="10">
            <el-card class="profile-card clickable" shadow="always" @click="router.push('/profile')">
              <div class="profile-header">
                <el-avatar v-if="user.avatar" :size="64" :src="user.avatar" />
                <el-avatar v-else :size="64" class="custom-avatar">{{ user.name?.charAt(0) }}</el-avatar>
                <div class="profile-info">
                  <h3 class="name">{{ user.name }}</h3>
                  <p class="role">{{ user.role }} · {{ user.dept }}</p>
                  <div class="emp-id">{{ user.employeeId }}</div>
                </div>
              </div>
              
              <div class="profile-details">
                <div class="detail-item">
                  <span class="label">关注方向</span>
                  <span class="value">{{ userFocusLabel }}</span>
                </div>
                <div class="detail-item">
                  <span class="label">联系方式</span>
                  <span class="value">{{ user.contact }}</span>
                </div>
              </div>

              <div class="profile-tags">
                <el-tag v-for="tag in user.tags" :key="tag" class="custom-tag" round effect="dark">
                  {{ tag }}
                </el-tag>
              </div>
            </el-card>
          </el-col>
        </el-row>

        <el-row :gutter="20" class="quick-stats-row">
          <el-col v-for="item in quickStats" :key="item.label" :xs="12" :sm="6">
            <el-card shadow="hover" class="stat-card">
              <template #header>
                <div class="stat-header">
                  <span>{{ item.label }}</span>
                  <el-tag :type="item.type" size="small">{{ item.trend }}</el-tag>
                </div>
              </template>
              <div class="stat-value" :class="'text-' + item.type">{{ item.value }}</div>
            </el-card>
          </el-col>
        </el-row>
      </el-header>

      <el-main class="app-main">
        <el-row :gutter="20">
          <!-- Main Content -->
          <el-col :span="18">
            <el-tabs v-model="activeTab" type="border-card" class="task-tabs">
              <!-- TODO List -->
              <el-tab-pane label="待办任务" name="todo">
                <div class="pane-header">
                  <h3>待办任务列表</h3>
                  <el-button-group>
                    <el-button type="primary" :icon="Promotion" @click="handleSync">同步任务</el-button>
                    <el-dropdown @command="handleSort">
                      <el-button :icon="Files">
                        排序筛选<el-icon class="el-icon--right"><arrow-down /></el-icon>
                      </el-button>
                      <template #dropdown>
                        <el-dropdown-menu>
                          <el-dropdown-item command="priority">按优先级排序</el-dropdown-item>
                          <el-dropdown-item command="deadline">按截止时间排序</el-dropdown-item>
                          <el-dropdown-item command="progress">按任务进度排序</el-dropdown-item>
                        </el-dropdown-menu>
                      </template>
                    </el-dropdown>
                  </el-button-group>
                </div>
                <el-row :gutter="20">
                  <el-col v-for="task in todoTasks" :key="task.title" :span="12">
                    <el-card shadow="hover" class="task-card">
                      <div class="task-card-header">
                        <span class="task-title">{{ task.title }}</span>
                        <el-tag :type="task.status">{{ task.priority }}优先级</el-tag>
                      </div>
                      <div class="task-body">
                        <p><el-icon><Collection /></el-icon> {{ task.category }}</p>
                        <p><el-icon><Timer /></el-icon> 截止: {{ task.deadline }}</p>
                        <div class="progress-box">
                          <div class="progress-label">进度: {{ task.progress }}%</div>
                          <el-progress :percentage="task.progress" :status="task.progress === 100 ? 'success' : ''" />
                        </div>
                      </div>
                    </el-card>
                  </el-col>
                </el-row>
              </el-tab-pane>

              <!-- Status List -->
              <el-tab-pane label="任务状态" name="status">
                <div class="pane-header">
                  <h3>实时状态跟踪</h3>
                  <el-button type="primary" plain :icon="Check" @click="handleReport">一键报备</el-button>
                </div>
                <el-table :data="statusTasks" style="width: 100%">
                  <el-table-column prop="title" label="任务名称" />
                  <el-table-column label="状态" width="120">
                    <template #default="scope">
                      <el-tag :type="scope.row.type">{{ scope.row.status }}</el-tag>
                    </template>
                  </el-table-column>
                  <el-table-column prop="deadline" label="截止日期" width="120" />
                  <el-table-column label="进度">
                    <template #default="scope">
                      <el-progress :percentage="scope.row.progress" :status="scope.row.progress === 100 ? 'success' : ''" />
                    </template>
                  </el-table-column>
                </el-table>
              </el-tab-pane>

              <!-- History -->
              <el-tab-pane label="历史记录" name="history">
                <div class="pane-header">
                  <h3>历史完成任务</h3>
                  <el-button :icon="Document" @click="handleExportHistory">导出记录</el-button>
                </div>
                <el-timeline>
                  <el-timeline-item
                    v-for="task in historyTasks"
                    :key="task.title"
                    :timestamp="task.finishedAt"
                    :type="task.type"
                    placement="top"
                  >
                    <el-card shadow="hover">
                      <h4>{{ task.title }}</h4>
                      <div class="history-meta">
                        <div class="score-display">
                          <el-rate :model-value="task.score / 20" disabled text-color="#ff9900" />
                          <span class="score-text">{{ task.score }} 分</span>
                        </div>
                        <el-tag size="small" class="ml-2">{{ task.category }}</el-tag>
                      </div>
                      <p class="feedback-text">
                        <el-icon><InfoFilled /></el-icon> 主管评价: {{ task.feedback }}
                      </p>
                    </el-card>
                  </el-timeline-item>
                </el-timeline>
              </el-tab-pane>
            </el-tabs>

            <!-- 部门统计树表 -->
            <el-card shadow="never" class="mt-4">
              <template #header>
                <div class="card-header">
                  <span><el-icon><Collection /></el-icon> 部门任务总览（层级汇总）</span>
                </div>
              </template>
              <el-table
                :data="deptStats"
                row-key="deptId"
                default-expand-all
                :tree-props="{ children: 'children', hasChildren: 'hasChildren' }"
              >
                <el-table-column prop="deptName" label="部门" width="220" />
                <el-table-column prop="totalCount" label="总任务" align="center" width="100" />
                <el-table-column label="完成率" min-width="150">
                  <template #default="scope">
                    <el-progress :percentage="scope.row.completionRate || 0" />
                  </template>
                </el-table-column>
                <el-table-column prop="overdueCount" label="逾期数" align="center" width="100">
                  <template #default="scope">
                    <span :class="scope.row.overdueCount > 0 ? 'text-danger' : ''">{{ scope.row.overdueCount }}</span>
                  </template>
                </el-table-column>
                <el-table-column label="逾期率" min-width="150">
                  <template #default="scope">
                    <el-progress :percentage="scope.row.overdueRate || 0" status="exception" />
                  </template>
                </el-table-column>
              </el-table>
            </el-card>
          </el-col>

          <!-- Sidebar -->
          <el-col :span="6">
            <el-card class="alert-side-card" shadow="never">
              <template #header>
                <div class="card-header">
                  <span><el-icon><Promotion /></el-icon> 时效提醒</span>
                </div>
              </template>
              <el-alert
                v-for="(tip, index) in focusTips"
                :key="index"
                :title="tip.text"
                :type="tip.type"
                :closable="false"
                show-icon
                class="mb-3"
              />
            </el-card>

            <el-card class="capability-card mt-4" shadow="never">
              <template #header>
                <span><el-icon><TrendCharts /></el-icon> 能力画像</span>
              </template>
              <p class="capability-text">{{ capability.text }}</p>
              <div class="cap-tags">
                <el-tag v-for="tag in capability.tags" :key="tag" size="small" :type="tag.includes('擅长') ? 'success' : 'primary'">{{ tag }}</el-tag>
              </div>
              <el-divider />
              <h4>本周计划</h4>
              <ul class="plan-list">
                <li>完成犬区巡检标准化流程更新</li>
                <li>整理 1 月维护记录并提交审核</li>
                <li>协助部门完成环境安全自查</li>
              </ul>
            </el-card>
          </el-col>
        </el-row>
      </el-main>
    </el-container>
  </div>
</template>

<style scoped>
.app-container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 20px;
}

.app-header {
  padding-bottom: 40px;
}

.hero-content {
  padding: 20px 0;
}

.hero-title {
  font-size: 2.5rem;
  margin: 15px 0;
  color: #303133;
}

.hero-sub {
  font-size: 1.1rem;
  color: #606266;
  margin-bottom: 30px;
}

.hero-actions {
  display: flex;
  gap: 15px;
}

.profile-card {
  border-radius: 20px;
  background: #ffffff;
  border: 1px solid rgba(107, 90, 74, 0.1);
  color: #303133;
  padding: 10px;
  box-shadow: 0 12px 30px rgba(107, 90, 74, 0.08) !important;
}

.profile-card.clickable {
  cursor: pointer;
  transition: transform 0.2s ease;
}

.profile-card.clickable:hover {
  transform: translateY(-5px);
}

.profile-header {
  display: flex;
  align-items: center;
  gap: 20px;
  margin-bottom: 25px;
}

.custom-avatar {
  background: linear-gradient(135deg, #2a9d8f 0%, #264653 100%);
  font-size: 24px;
  font-weight: bold;
  color: #fff;
  box-shadow: 0 4px 15px rgba(42, 157, 143, 0.2);
}

.profile-info .name {
  margin: 0 0 4px;
  font-size: 1.5rem;
  color: #2d2a26;
  font-weight: 600;
}

.profile-info .role {
  margin: 0 0 8px;
  color: #6b5a4a;
  font-size: 0.9rem;
}

.emp-id {
  display: inline-block;
  padding: 2px 12px;
  background: #f6f0e7;
  border-radius: 6px;
  font-size: 0.75rem;
  color: #8c7e6a;
  font-family: monospace;
  font-weight: 600;
}

.profile-details {
  background: #fdfaf6;
  border-radius: 12px;
  padding: 15px;
  margin-bottom: 20px;
  border: 1px dashed rgba(107, 90, 74, 0.2);
}

.detail-item {
  display: flex;
  justify-content: space-between;
  padding: 8px 0;
}

.detail-item:not(:last-child) {
  border-bottom: 1px solid rgba(107, 90, 74, 0.05);
}

.detail-item .label {
  color: #8c7e6a;
  font-size: 0.85rem;
}

.detail-item .value {
  color: #2d2a26;
  font-size: 0.85rem;
  font-weight: 500;
}

.profile-tags {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.custom-tag {
  border: none;
  background: rgba(42, 157, 143, 0.1) !important;
  color: #2a9d8f !important;
  font-weight: 600;
}

.quick-stats-row {
  margin-top: 30px;
}

.stat-card {
  border-radius: 12px;
}

.stat-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.stat-value {
  font-size: 2rem;
  font-weight: bold;
  text-align: center;
  padding: 10px 0;
}

.task-tabs {
  border-radius: 12px;
  min-height: 600px;
}

.pane-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.task-card {
  margin-bottom: 20px;
  border-radius: 10px;
}

.task-card-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 15px;
}

.task-title {
  font-weight: bold;
  font-size: 1.1rem;
}

.task-body p {
  margin: 8px 0;
  display: flex;
  align-items: center;
  gap: 8px;
  color: #606266;
}

.progress-box {
  margin-top: 15px;
}

.progress-label {
  font-size: 0.9rem;
  margin-bottom: 5px;
  color: #909399;
}

.history-meta {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 10px 0;
}

.score-display {
  display: flex;
  align-items: center;
  gap: 8px;
}

.score-text {
  color: #ff9900;
  font-weight: bold;
  font-size: 1.1rem;
}

.feedback-text {
  background: #f4f4f5;
  padding: 10px;
  border-radius: 6px;
  font-size: 0.9rem;
  color: #606266;
  display: flex;
  align-items: center;
  gap: 8px;
}

.alert-side-card {
  border-radius: 12px;
}

.capability-card {
  border-radius: 12px;
}

.capability-text {
  font-size: 0.95rem;
  color: #606266;
  line-height: 1.6;
}

.cap-tags {
  display: flex;
  gap: 5px;
  margin-top: 10px;
}

.plan-list {
  padding-left: 20px;
  font-size: 0.9rem;
  color: #606266;
}

.plan-list li {
  margin-bottom: 8px;
}

.mb-3 { margin-bottom: 12px; }
.mt-4 { margin-top: 20px; }
.ml-2 { margin-left: 8px; }

.text-primary { color: #409eff; }
.text-success { color: #67c23a; }
.text-warning { color: #e6a23c; }
.text-danger { color: #f56c6c; }
</style>