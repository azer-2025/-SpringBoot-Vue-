<template>
  <div class="app-container workbench">
    <el-row :gutter="16" class="mb12">
      <el-col :span="24">
        <el-card shadow="never" class="headline-card">
          <div class="headline">
            <div>
              <div class="headline-title">个人工作台</div>
              <div class="headline-sub">基于服务器时间实时计算任务时效，优先处理临期与逾期任务。</div>
            </div>
            <div class="headline-actions">
              <el-button v-if="canViewTask" type="primary" icon="Tickets" @click="goTaskList">任务列表</el-button>
              <el-button v-if="canViewTask" type="warning" plain icon="AlarmClock" @click="goDueSoon">即将到期</el-button>
              <el-button v-if="canViewTask" type="danger" plain icon="WarningFilled" @click="goOverdue">逾期任务</el-button>
              <el-button v-if="canReview" type="warning" icon="Check" @click="goReviewList">待审核</el-button>
            </div>
          </div>
          <el-alert
            v-if="alertVisible"
            :title="alertMessage"
            :type="alertType"
            show-icon
            class="mt12"
          />
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" class="mb12">
      <el-col v-for="card in statCards" :key="card.label" :span="4">
        <el-card shadow="hover">
          <div class="card-title">{{ card.label }}</div>
          <div class="card-value" :class="card.type">{{ card.value }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" class="mb12">
      <el-col :span="12">
        <el-card shadow="never">
          <template #header>
            <span>即将到期任务</span>
          </template>
          <el-table v-loading="loading" :data="summary.dueSoonList || []" size="small">
            <el-table-column label="任务名称" prop="taskName" :show-overflow-tooltip="true" />
            <el-table-column label="截止时间" prop="dueTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
            <el-table-column label="执行人" prop="executorName" width="120" />
          </el-table>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card shadow="never">
          <template #header>
            <span>逾期任务</span>
          </template>
          <el-table v-loading="loading" :data="summary.overdueList || []" size="small">
            <el-table-column label="任务名称" prop="taskName" :show-overflow-tooltip="true" />
            <el-table-column label="截止时间" prop="dueTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
            <el-table-column label="执行人" prop="executorName" width="120" />
          </el-table>
        </el-card>
      </el-col>
    </el-row>

    <el-row v-if="canReview" :gutter="16">
      <el-col :span="24">
        <el-card shadow="never">
          <template #header>
            <span>待审核任务提醒</span>
          </template>
          <el-alert
            v-if="reviewAlertVisible"
            :title="reviewAlertMessage"
            type="warning"
            show-icon
            class="mb12"
          />
          <el-table v-loading="reviewLoading" :data="reviewSummary.reviewList || []" size="small">
            <el-table-column label="任务名称" prop="taskName" :show-overflow-tooltip="true" />
            <el-table-column label="提交时间" prop="submitTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.submitTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
            <el-table-column label="截止时间" prop="dueTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
            <el-table-column label="执行人" prop="executorName" width="120" />
          </el-table>
        </el-card>
      </el-col>
    </el-row>
    <el-row :gutter="16" class="mb12">
      <el-col :span="24">
        <el-card shadow="never">
          <template #header>
            <span>系统公告</span>
            <el-button type="text" icon="Message" @click="goNoticeCenter">更多公告</el-button>
          </template>
          <el-table v-loading="noticeLoading" :data="noticeList" size="small">
            <el-table-column label="标题" prop="noticeTitle" :show-overflow-tooltip="true" />
            <el-table-column label="类型" prop="noticeType" width="120">
              <template #default="scope">
                <dict-tag :options="sys_notice_type" :value="scope.row.noticeType" />
              </template>
            </el-table-column>
            <el-table-column label="范围" prop="noticeScope" width="110">
              <template #default="scope">
                <el-tag :type="scope.row.noticeScope === '1' ? 'warning' : 'success'">
                  {{ formatNoticeScope(scope.row.noticeScope) }}
                </el-tag>
              </template>
            </el-table-column>
            <el-table-column label="创建时间" prop="createTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="120">
              <template #default="scope">
                <el-button type="text" icon="View" @click="openNoticeDetail(scope.row)">查看</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
    </el-row>
    <el-dialog v-model="noticeDialogVisible" title="公告详情" width="640px">
      <el-descriptions column="2" border>
        <el-descriptions-item label="标题">{{ activeNotice.noticeTitle }}</el-descriptions-item>
        <el-descriptions-item label="类型">
          <dict-tag :options="sys_notice_type" :value="activeNotice.noticeType" />
        </el-descriptions-item>
        <el-descriptions-item label="范围">{{ formatNoticeScope(activeNotice.noticeScope) }}</el-descriptions-item>
        <el-descriptions-item label="部门">{{ activeNotice.deptName || '-' }}</el-descriptions-item>
        <el-descriptions-item label="创建时间" :span="2">
          {{ parseTime(activeNotice.createTime, '{y}-{m}-{d} {h}:{i}') }}
        </el-descriptions-item>
      </el-descriptions>
      <el-divider />
      <div class="notice-content" v-html="activeNotice.noticeContent"></div>
    </el-dialog>
  </div>
</template>

<script setup name="Index">
import { computed, getCurrentInstance, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import { getPersonalSummary, getReviewSummary } from '@/api/task/board'
import { listNotice } from '@/api/system/notice'
import useUserStore from '@/store/modules/user'

const router = useRouter()
const userStore = useUserStore()
const { proxy } = getCurrentInstance()
const { sys_notice_type, sys_notice_scope } = proxy.useDict('sys_notice_type', 'sys_notice_scope')

const summary = ref({})
const reviewSummary = ref({})
const loading = ref(false)
const reviewLoading = ref(false)
const noticeList = ref([])
const noticeLoading = ref(false)
const noticeDialogVisible = ref(false)
const noticeDetail = ref(null)
const activeNotice = computed(() => noticeDetail.value || {})

const canViewTask = computed(() => {
  return (
    userStore.roles.includes('admin') ||
    userStore.permissions.includes('task:task:list') ||
    userStore.permissions.includes('task:task:undone')
  )
})

const canReview = computed(() => {
  return userStore.roles.includes('manager') || userStore.roles.includes('admin') || userStore.permissions.includes('task:task:review')
})

const dueSoon = computed(() => Number(summary.value.dueSoon || 0))
const overdue = computed(() => Number(summary.value.overdue || 0))

const alertVisible = computed(() => dueSoon.value > 0 || overdue.value > 0)
const alertType = computed(() => (overdue.value > 0 ? 'error' : 'warning'))
const alertMessage = computed(() => {
  const parts = []
  if (dueSoon.value > 0) parts.push(`即将到期 ${dueSoon.value} 个`)
  if (overdue.value > 0) parts.push(`已逾期 ${overdue.value} 个`)
  return `提醒：你有 ${parts.join('，')} 任务，请优先处理。`
})

const reviewAlertVisible = computed(() => Number(reviewSummary.value.reviewCount || 0) > 0)
const reviewAlertMessage = computed(() => `待审核任务 ${reviewSummary.value.reviewCount || 0} 个，请尽快处理。`)

const statCards = computed(() => {
  const cards = [
    { label: '任务总量', value: summary.value.total || 0, type: '' },
    { label: '待处理', value: summary.value.pending || 0, type: '' },
    { label: '即将到期', value: summary.value.dueSoon || 0, type: 'warning' },
    { label: '已逾期', value: summary.value.overdue || 0, type: 'danger' },
    { label: '已完成', value: summary.value.completed || 0, type: 'success' }
  ]
  if (canReview.value) {
    cards.push({ label: '待审核', value: reviewSummary.value.reviewCount || 0, type: 'warning' })
  } else {
    cards.push({ label: '我的进度', value: `${summary.value.completed || 0}/${summary.value.total || 0}`, type: 'info' })
  }
  return cards
})

function loadSummary() {
  loading.value = true
  getPersonalSummary().then(res => {
    summary.value = res.data || {}
  }).finally(() => {
    loading.value = false
  })
}

function loadReviewSummary() {
  if (!canReview.value) return
  reviewLoading.value = true
  getReviewSummary().then(res => {
    reviewSummary.value = res.data || {}
  }).finally(() => {
    reviewLoading.value = false
  })
}

function loadNotices() {
  noticeLoading.value = true
  listNotice({ pageNum: 1, pageSize: 5, status: '0' })
    .then(res => {
      noticeList.value = res.rows || []
    })
    .finally(() => {
      noticeLoading.value = false
    })
}

function openNoticeDetail(notice) {
  noticeDetail.value = notice
  noticeDialogVisible.value = true
}

function goNoticeCenter() {
  router.push('/system/notice')
}

function formatNoticeScope(value) {
  const option = (sys_notice_scope.value || []).find(item => item.value === value)
  return option ? option.label : '全员'
}

function goTaskList() {
  if (userStore.permissions.includes('task:task:undone')) {
    router.push('/task/undone')
  } else {
    router.push('/task/list')
  }
}

function goReviewList() {
  router.push({ path: '/task/list', query: { status: '2' } })
}

function goDueSoon() {
  router.push({ path: '/task/list', query: { timeStatus: 'soon' } })
}

function goOverdue() {
  router.push({ path: '/task/list', query: { timeStatus: 'overdue' } })
}

onMounted(() => {
  loadSummary()
  loadReviewSummary()
  loadNotices()
})
</script>

<style scoped lang="scss">
.workbench {
  .headline {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .headline-title {
    font-size: 18px;
    font-weight: 600;
    color: #303133;
  }

  .headline-sub {
    margin-top: 6px;
    color: #909399;
    font-size: 13px;
  }

  .headline-actions {
    display: flex;
    gap: 8px;
  }

  .mb12 {
    margin-bottom: 12px;
  }

  .mt12 {
    margin-top: 12px;
  }

  .card-title {
    font-size: 14px;
    color: #909399;
  }

  .card-value {
    font-size: 24px;
    font-weight: 600;
    margin-top: 6px;
  }

  .card-value.success {
    color: #67c23a;
  }

  .card-value.warning {
    color: #e6a23c;
  }

  .card-value.danger {
    color: #f56c6c;
  }

  .card-value.info {
    color: #409eff;
  }

  .notice-content {
    min-height: 120px;
    color: #424242;
  }
}
</style>
