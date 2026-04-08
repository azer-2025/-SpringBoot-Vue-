<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch">
      <el-form-item label="任务名称" prop="taskName">
        <el-input
          v-model="queryParams.taskName"
          placeholder="请输入任务名称"
          clearable
          style="width: 200px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="任务类型" prop="taskType">
        <el-select v-model="queryParams.taskType" placeholder="请选择任务类型" clearable style="width: 200px">
          <el-option v-for="dict in biz_task_type" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="优先级" prop="priority">
        <el-select v-model="queryParams.priority" placeholder="请选择优先级" clearable style="width: 200px">
          <el-option v-for="dict in biz_task_priority" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable style="width: 200px">
          <el-option v-for="dict in biz_task_status" :key="dict.value" :label="dict.label" :value="dict.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="执行人" prop="executorId">
        <el-select v-model="queryParams.executorId" placeholder="请选择执行人" clearable style="width: 200px">
          <el-option
            v-for="user in userOptions"
            :key="user.userId"
            :label="formatUserLabel(user)"
            :value="user.userId"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="创建时间">
        <el-date-picker
          v-model="dateRange"
          value-format="YYYY-MM-DD"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          style="width: 240px"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="24">
        <el-button-group>
          <el-button :type="activeTimeFilter === '' ? 'primary' : 'default'" @click="setTimeFilter('')">全部</el-button>
          <el-button :type="activeTimeFilter === 'soon' ? 'warning' : 'default'" @click="setTimeFilter('soon')">即将到期</el-button>
          <el-button :type="activeTimeFilter === 'overdue' ? 'danger' : 'default'" @click="setTimeFilter('overdue')">已逾期</el-button>
        </el-button-group>
        <el-tag
          v-if="activeTimeFilter"
          class="ml10"
          closable
          @close="clearTimeFilter"
        >时效筛选：{{ timeFilterLabel }}</el-tag>
      </el-col>
    </el-row>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="Plus" @click="handleAdd" v-hasPermi="['task:task:add']">新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="Edit" :disabled="single" @click="handleUpdate" v-hasPermi="['task:task:edit']">修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="Delete" :disabled="multiple" @click="handleDelete" v-hasPermi="['task:task:remove']">删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" plain icon="Download" @click="handleExport" v-hasPermi="['task:task:export']">导出</el-button>
      </el-col>
      <right-toolbar v-model:showSearch="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="taskList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="任务ID" align="center" prop="taskId" width="90" />
      <el-table-column label="任务名称" align="center" prop="taskName" :show-overflow-tooltip="true" />
      <el-table-column label="类型" align="center" prop="taskType" width="110">
        <template #default="scope">
          <dict-tag :options="biz_task_type" :value="scope.row.taskType" />
        </template>
      </el-table-column>
      <el-table-column label="优先级" align="center" prop="priority" width="90">
        <template #default="scope">
          <dict-tag :options="biz_task_priority" :value="scope.row.priority" />
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="110">
        <template #default="scope">
          <dict-tag :options="biz_task_status" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="进度" align="center" prop="progress" width="140">
        <template #default="scope">
          <el-progress :percentage="scope.row.progress || 0" :status="progressStatus(scope.row)" />
        </template>
      </el-table-column>
      <el-table-column label="执行人" align="center" prop="executorName" width="120" />
      <el-table-column label="部门" align="center" prop="deptName" width="120" />
      <el-table-column label="截止时间" align="center" prop="dueTime" width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="时效" align="center" prop="timeStatus" width="100">
        <template #default="scope">
          <el-tag :type="timeStatusType(scope.row.timeStatus)">{{ timeStatusLabel(scope.row.timeStatus) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="评分" align="center" prop="score" width="80" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template #default="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="280">
        <template #default="scope">
          <el-button link type="primary" icon="View" @click="handleView(scope.row)">详情</el-button>
          <el-button link type="primary" icon="Edit" @click="handleUpdate(scope.row)" v-if="isManager" v-hasPermi="['task:task:edit']">修改</el-button>
          <el-button link type="primary" icon="Delete" @click="handleDelete(scope.row)" v-if="isManager" v-hasPermi="['task:task:remove']">删除</el-button>
          <el-button link type="primary" icon="Edit" @click="handleProgress(scope.row)" v-if="canProgress(scope.row)" v-hasPermi="['task:task:progress']">进度</el-button>
          <el-button link type="primary" icon="Upload" @click="handleSubmit(scope.row)" v-if="canSubmit(scope.row)" v-hasPermi="['task:task:submit']">提交</el-button>
          <el-button link type="primary" icon="Check" @click="handleReview(scope.row)" v-if="canReview(scope.row)" v-hasPermi="['task:task:review']">审核</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      v-model:page="queryParams.pageNum"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- Add/Edit dialog -->
    <el-dialog :title="title" v-model="open" width="780px" append-to-body>
      <el-form ref="taskRef" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="任务名称" prop="taskName">
              <el-input v-model="form.taskName" placeholder="请输入任务名称" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="任务类型" prop="taskType">
              <el-select v-model="form.taskType" placeholder="请选择任务类型">
                <el-option v-for="dict in biz_task_type" :key="dict.value" :label="dict.label" :value="dict.value" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="优先级" prop="priority">
              <el-select v-model="form.priority" placeholder="请选择优先级">
                <el-option v-for="dict in biz_task_priority" :key="dict.value" :label="dict.label" :value="dict.value" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="执行人" prop="executorId">
              <el-select v-model="form.executorId" placeholder="请选择执行人" filterable>
                <el-option
                  v-for="user in sortedUserOptions"
                  :key="user.userId"
                  :label="formatUserLabel(user)"
                  :value="user.userId"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="推荐执行人">
              <div v-if="recommendUsers.length" class="recommend-list">
                <el-tag
                  v-for="user in recommendUsers"
                  :key="user.userId"
                  type="success"
                  effect="plain"
                  class="recommend-tag"
                  @click="selectExecutor(user.userId)"
                >
                  {{ formatRecommendLabel(user) }}
                </el-tag>
              </div>
              <el-tag v-else type="info" effect="plain">暂无匹配画像</el-tag>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="截止时间" prop="dueTime">
              <el-date-picker
                v-model="form.dueTime"
                type="datetime"
                value-format="YYYY-MM-DD HH:mm:ss"
                placeholder="请选择截止时间"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="状态" prop="status">
              <el-select v-model="form.status" placeholder="请选择状态">
                <el-option v-for="dict in biz_task_status" :key="dict.value" :label="dict.label" :value="dict.value" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="24">
            <el-form-item label="任务描述" prop="taskContent">
              <el-input v-model="form.taskContent" type="textarea" rows="4" placeholder="请输入任务描述" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitForm">确 定</el-button>
          <el-button @click="cancel">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- Progress dialog -->
    <el-dialog title="进度更新" v-model="openProgress" width="600px" append-to-body>
      <el-form ref="progressRef" :model="progressForm" :rules="progressRules" label-width="90px">
        <el-form-item label="进度" prop="progress">
          <el-slider v-model="progressForm.progress" :min="0" :max="100" show-input />
        </el-form-item>
        <el-form-item label="状态" prop="status">
          <el-select v-model="progressForm.status" placeholder="请选择状态">
            <el-option v-for="dict in progressStatusOptions" :key="dict.value" :label="dict.label" :value="dict.value" />
          </el-select>
        </el-form-item>
        <el-form-item label="说明" prop="content">
          <el-input v-model="progressForm.content" type="textarea" rows="3" placeholder="请输入进度说明" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitProgress">确 定</el-button>
          <el-button @click="openProgress = false">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- Review dialog -->
    <el-dialog title="任务审核" v-model="openReview" width="600px" append-to-body>
      <el-form ref="reviewRef" :model="reviewForm" :rules="reviewRules" label-width="90px">
        <el-form-item label="审核结果" prop="result">
          <el-radio-group v-model="reviewForm.result">
            <el-radio v-for="dict in biz_review_result" :key="dict.value" :value="dict.value">{{ dict.label }}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="评分" prop="score">
          <el-input-number v-model="reviewForm.score" :min="0" :max="100" />
        </el-form-item>
        <el-form-item label="评语" prop="comment">
          <el-input v-model="reviewForm.comment" type="textarea" rows="3" placeholder="请输入评语" />
        </el-form-item>
      </el-form>
      <template #footer>
        <div class="dialog-footer">
          <el-button type="primary" @click="submitReview">确 定</el-button>
          <el-button @click="openReview = false">取 消</el-button>
        </div>
      </template>
    </el-dialog>

    <!-- Detail dialog -->
    <el-dialog title="任务详情" v-model="openView" width="900px" append-to-body>
      <el-descriptions :column="2" border>
        <el-descriptions-item label="任务名称">{{ viewForm.taskName }}</el-descriptions-item>
        <el-descriptions-item label="任务类型">
          <dict-tag :options="biz_task_type" :value="viewForm.taskType" />
        </el-descriptions-item>
        <el-descriptions-item label="优先级">
          <dict-tag :options="biz_task_priority" :value="viewForm.priority" />
        </el-descriptions-item>
        <el-descriptions-item label="状态">
          <dict-tag :options="biz_task_status" :value="viewForm.status" />
        </el-descriptions-item>
        <el-descriptions-item label="执行人">{{ viewForm.executorName }}</el-descriptions-item>
        <el-descriptions-item label="部门">{{ viewForm.deptName }}</el-descriptions-item>
        <el-descriptions-item label="截止时间">{{ parseTime(viewForm.dueTime, '{y}-{m}-{d} {h}:{i}') }}</el-descriptions-item>
        <el-descriptions-item label="评分">{{ viewForm.score }}</el-descriptions-item>
        <el-descriptions-item label="任务描述" :span="2">{{ viewForm.taskContent }}</el-descriptions-item>
      </el-descriptions>

      <el-divider content-position="left">进度记录</el-divider>
      <el-table :data="progressList" size="small">
        <el-table-column label="时间" prop="createTime" width="160">
          <template #default="scope">
            <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d} {h}:{i}') }}</span>
          </template>
        </el-table-column>
        <el-table-column label="进度" prop="progress" width="100" />
        <el-table-column label="状态" prop="status" width="100">
          <template #default="scope">
            <dict-tag :options="biz_task_status" :value="scope.row.status" />
          </template>
        </el-table-column>
        <el-table-column label="说明" prop="content" />
        <el-table-column label="更新人" prop="createBy" width="120" />
      </el-table>

      <el-divider content-position="left">审核记录</el-divider>
      <el-table :data="reviewList" size="small">
        <el-table-column label="时间" prop="reviewTime" width="160">
          <template #default="scope">
            <span>{{ parseTime(scope.row.reviewTime, '{y}-{m}-{d} {h}:{i}') }}</span>
          </template>
        </el-table-column>
        <el-table-column label="结果" prop="result" width="100">
          <template #default="scope">
            <dict-tag :options="biz_review_result" :value="scope.row.result" />
          </template>
        </el-table-column>
        <el-table-column label="评分" prop="score" width="80" />
        <el-table-column label="评语" prop="comment" />
        <el-table-column label="审核人" prop="reviewBy" width="120" />
      </el-table>
    </el-dialog>
  </div>
</template>

<script setup name="BizTask">
import { useRoute, useRouter } from 'vue-router'
import { listTask, getTask, addTask, updateTask, delTask, updateTaskProgress, submitTask, reviewTask, listTaskProgress, listTaskReview } from '@/api/task/task'
import { getTaskConfig } from '@/api/task/board'
import { listAbility } from '@/api/task/stats'
import { listUser } from '@/api/system/user'
import useUserStore from '@/store/modules/user'

const { proxy } = getCurrentInstance()
const { biz_task_type, biz_task_priority, biz_task_status, biz_review_result } = proxy.useDict(
  'biz_task_type',
  'biz_task_priority',
  'biz_task_status',
  'biz_review_result'
)

const userStore = useUserStore()
const route = useRoute()
const router = useRouter()
const currentUserId = computed(() => Number(userStore.id))
const isManager = computed(() => userStore.roles.includes('manager') || userStore.roles.includes('admin'))
const canViewAbility = computed(() => userStore.permissions.includes('task:stats:list') || userStore.roles.includes('admin'))

const taskList = ref([])
const open = ref(false)
const openProgress = ref(false)
const openReview = ref(false)
const openView = ref(false)
const loading = ref(true)
const showSearch = ref(true)
const ids = ref([])
const single = ref(true)
const multiple = ref(true)
const total = ref(0)
const title = ref('')
const dateRange = ref([])
const soonHours = ref(24)

const userOptions = ref([])
const abilityMap = ref({})
const progressList = ref([])
const reviewList = ref([])
const viewForm = ref({})

const data = reactive({
  form: {},
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    taskName: undefined,
    taskType: undefined,
    priority: undefined,
    status: undefined,
    timeStatus: undefined,
    executorId: undefined,
    createBy: undefined
  },
  rules: {
    taskName: [{ required: true, message: '任务名称不能为空', trigger: 'blur' }],
    taskType: [{ required: true, message: '任务类型不能为空', trigger: 'change' }],
    priority: [{ required: true, message: '优先级不能为空', trigger: 'change' }],
    executorId: [{ required: true, message: '执行人不能为空', trigger: 'change' }]
  }
})

const progressForm = ref({})
const reviewForm = ref({})

const progressRules = {
  progress: [{ required: true, message: '进度不能为空', trigger: 'change' }],
  status: [{ required: true, message: '状态不能为空', trigger: 'change' }]
}

const reviewRules = {
  result: [{ required: true, message: '审核结果不能为空', trigger: 'change' }],
  score: [{ required: true, message: '评分不能为空', trigger: 'change' }]
}

const { queryParams, form, rules } = toRefs(data)

const activeTimeFilter = computed(() => {
  return route.query.timeStatus ? String(route.query.timeStatus) : ''
})

const timeFilterLabel = computed(() => {
  if (activeTimeFilter.value === 'soon') return `即将到期(${soonHours.value}h)`
  if (activeTimeFilter.value === 'overdue') return '已逾期'
  return '全部'
})

function setTimeFilter(value) {
  const nextQuery = { ...route.query }
  if (!value) {
    delete nextQuery.timeStatus
  } else {
    nextQuery.timeStatus = value
  }
  router.push({ path: route.path, query: nextQuery })
}

function clearTimeFilter() {
  setTimeFilter('')
}

function loadTaskConfig() {
  getTaskConfig().then(res => {
    const hours = Number(res?.data?.soonHours)
    if (!Number.isNaN(hours) && hours > 0) {
      soonHours.value = hours
    }
  })
}

function applyRouteFilters() {
  const status = route.query.status
  const timeStatus = route.query.timeStatus
  if (status === undefined || status === null || status === '') {
    queryParams.value.status = undefined
  } else {
    queryParams.value.status = String(status)
  }
  if (timeStatus === undefined || timeStatus === null || timeStatus === '') {
    queryParams.value.timeStatus = undefined
  } else {
    queryParams.value.timeStatus = String(timeStatus)
  }
}

watch(
  () => [route.query.status, route.query.timeStatus],
  () => {
    applyRouteFilters()
    queryParams.value.pageNum = 1
    getList()
  },
  { immediate: true }
)

const progressStatusOptions = computed(() => {
  return biz_task_status.value.filter(item => item.value === '0' || item.value === '1')
})

function formatUserLabel(user) {
  const ability = abilityMap.value[user.userId]
  if (!ability || !ability.bestTypeLabel) return user.nickName
  const score = ability.avgScore !== undefined && ability.avgScore !== null ? Number(ability.avgScore).toFixed(1) : null
  const scoreText = score ? `·均分${score}` : ''
  return `${user.nickName}（擅长${ability.bestTypeLabel}${scoreText}）`
}

function formatRecommendLabel(user) {
  const ability = abilityMap.value[user.userId]
  if (!ability) return user.nickName
  const score = ability.avgScore !== undefined && ability.avgScore !== null ? Number(ability.avgScore).toFixed(1) : null
  const count = ability.taskCount !== undefined && ability.taskCount !== null ? Number(ability.taskCount) : null
  const parts = []
  if (ability.bestTypeLabel) parts.push(`擅长${ability.bestTypeLabel}`)
  if (score) parts.push(`均分${score}`)
  if (count) parts.push(`历史${count}单`)
  return parts.length ? `${user.nickName}（${parts.join('，')}）` : user.nickName
}

const sortedUserOptions = computed(() => {
  const list = [...userOptions.value]
  const taskType = form.value.taskType
  if (!taskType) return list
  return list.sort((a, b) => {
    const aAbility = abilityMap.value[a.userId]
    const bAbility = abilityMap.value[b.userId]
    const aMatch = aAbility && aAbility.bestType === taskType
    const bMatch = bAbility && bAbility.bestType === taskType
    if (aMatch !== bMatch) return aMatch ? -1 : 1
    const aScore = aAbility && aAbility.avgScore ? Number(aAbility.avgScore) : 0
    const bScore = bAbility && bAbility.avgScore ? Number(bAbility.avgScore) : 0
    return bScore - aScore
  })
})

const recommendUsers = computed(() => {
  const taskType = form.value.taskType
  if (!taskType) return []
  
  // 1. 定义任务类型与关注方向词典的映射逻辑 (例如: '1'研发类 -> 'research'技术研发)
  const typeToFocusMap = {
    '1': 'research',      // 研发类 -> 技术研发
    '2': 'efficiency',    // 行政类 -> 执行效率
    '3': 'emergency',     // 运维类 -> 紧急运维
  }
  const targetFocus = typeToFocusMap[taskType]

  return userOptions.value
    .map(user => {
      let score = 0
      const ability = abilityMap.value[user.userId]
      const userFocus = user.focus || ''
      
      // 匹配能力画像 (权重: 50)
      if (ability && ability.bestType === taskType) score += 50
      
      // 匹配个人关注方向 (权重: 30)
      if (targetFocus && userFocus.includes(targetFocus)) score += 30
      
      // 加上历史均分奖励 (权重: 0-20)
      if (ability && ability.avgScore) score += (Number(ability.avgScore) * 2)
      
      return { ...user, matchScore: score }
    })
    .filter(user => user.matchScore > 0)
    .sort((a, b) => b.matchScore - a.matchScore)
    .slice(0, 5)
})

function selectExecutor(userId) {
  form.value.executorId = userId
}

function progressStatus(row) {
  if (row.timeStatus === 'overdue') return 'exception'
  if (row.timeStatus === 'soon') return 'warning'
  if (row.status === '3') return 'success'
  return ''
}

function timeStatusLabel(status) {
  if (status === 'overdue') return '已逾期'
  if (status === 'soon') return '即将到期'
  if (status === 'done') return '已完成'
  return '正常'
}

function timeStatusType(status) {
  if (status === 'overdue') return 'danger'
  if (status === 'soon') return 'warning'
  if (status === 'done') return 'success'
  return 'info'
}

function canProgress(row) {
  return (row.executorId === currentUserId.value || isManager.value) && ['0', '1', '4'].includes(row.status)
}

function canSubmit(row) {
  return row.executorId === currentUserId.value && ['0', '1', '4'].includes(row.status)
}

function canReview(row) {
  return row.status === '2' && (isManager.value || row.createBy === userStore.name)
}

function getList() {
  loading.value = true
  listTask(proxy.addDateRange(queryParams.value, dateRange.value)).then(response => {
    taskList.value = response.rows
    total.value = response.total
    loading.value = false
  })
}

function getUsers() {
  // 获取所有正常状态的用户列表，用于选择执行人
  listUser({ pageNum: 1, pageSize: 1000, status: '0' }).then(res => {
    userOptions.value = res.rows || []
  })
  // 获取画像映射
  if (canViewAbility.value) {
    listAbility().then(res => {
      const map = {}
      ;(res.data || []).forEach(item => {
        map[item.userId] = {
          bestType: item.bestType,
          bestTypeLabel: item.bestTypeLabel,
          avgScore: item.avgScore,
          taskCount: item.taskCount
        }
      })
      abilityMap.value = map
    })
  }
}

function cancel() {
  open.value = false
  reset()
}

function reset() {
  form.value = {
    taskId: undefined,
    taskName: undefined,
    taskType: undefined,
    priority: undefined,
    status: '0',
    progress: 0,
    executorId: undefined,
    dueTime: undefined,
    taskContent: undefined
  }
  proxy.resetForm('taskRef')
}

function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

function resetQuery() {
  dateRange.value = []
  proxy.resetForm('queryRef')
  if (Object.keys(route.query).length > 0) {
    router.replace({ path: route.path, query: {} })
  } else {
    handleQuery()
  }
}

function handleSelectionChange(selection) {
  ids.value = selection.map(item => item.taskId)
  single.value = selection.length !== 1
  multiple.value = !selection.length
}

function handleAdd() {
  reset()
  getUsers()
  open.value = true
  title.value = '添加任务'
}

function handleUpdate(row) {
  reset()
  getUsers()
  const taskId = row.taskId || ids.value
  getTask(taskId).then(response => {
    form.value = response.data
    open.value = true
    title.value = '修改任务'
  })
}

function submitForm() {
  proxy.$refs['taskRef'].validate(valid => {
    if (valid) {
      if (form.value.taskId) {
        updateTask(form.value).then(() => {
          proxy.$modal.msgSuccess('修改成功')
          open.value = false
          getList()
        })
      } else {
        addTask(form.value).then(() => {
          proxy.$modal.msgSuccess('新增成功')
          open.value = false
          getList()
        })
      }
    }
  })
}

function handleDelete(row) {
  const taskIds = row.taskId || ids.value
  proxy.$modal.confirm('是否确认删除任务编号为"' + taskIds + '"的数据项？').then(function () {
    return delTask(taskIds)
  }).then(() => {
    getList()
    proxy.$modal.msgSuccess('删除成功')
  }).catch(() => {})
}

function handleExport() {
  const params = proxy.addDateRange(queryParams.value, dateRange.value)
  proxy.download('/task/task/export', { ...params }, `task_${new Date().getTime()}.xlsx`)
}

function handleProgress(row) {
  progressForm.value = {
    taskId: row.taskId,
    progress: row.progress || 0,
    status: row.status === '0' ? '0' : '1',
    content: ''
  }
  openProgress.value = true
}

function submitProgress() {
  proxy.$refs['progressRef'].validate(valid => {
    if (valid) {
      updateTaskProgress(progressForm.value).then(() => {
        proxy.$modal.msgSuccess('进度更新成功')
        openProgress.value = false
        getList()
      })
    }
  })
}

function handleSubmit(row) {
  proxy.$modal.confirm('确认提交任务审核吗？').then(() => {
    return submitTask(row.taskId)
  }).then(() => {
    proxy.$modal.msgSuccess('提交成功')
    getList()
  }).catch(() => {})
}

function handleReview(row) {
  reviewForm.value = {
    taskId: row.taskId,
    result: '1',
    score: row.score || 100,
    comment: ''
  }
  openReview.value = true
}

function submitReview() {
  proxy.$refs['reviewRef'].validate(valid => {
    if (valid) {
      reviewTask(reviewForm.value).then(() => {
        proxy.$modal.msgSuccess('审核完成')
        openReview.value = false
        getList()
      })
    }
  })
}

function handleView(row) {
  viewForm.value = {}
  progressList.value = []
  reviewList.value = []
  getTask(row.taskId).then(res => {
    viewForm.value = res.data
  })
  listTaskProgress(row.taskId).then(res => {
    progressList.value = res.data || []
  })
  listTaskReview(row.taskId).then(res => {
    reviewList.value = res.data || []
  })
  openView.value = true
}

getUsers()
loadTaskConfig()
</script>

<style scoped>
.recommend-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}
.recommend-tag {
  cursor: pointer;
}
</style>
