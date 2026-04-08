<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryRef" :inline="true" v-show="showSearch">
      <el-form-item label="人员" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入人员姓名"
          clearable
          style="width: 200px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="Search" @click="handleQuery">搜索</el-button>
        <el-button icon="Refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="16" class="mb12">
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="card-title">人员数</div>
          <div class="card-value">{{ summary.totalUsers }}</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="card-title">完成总量</div>
          <div class="card-value success">{{ summary.completedTotal }}</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="card-title">平均准时率</div>
          <div class="card-value warning">{{ summary.avgOnTimeRate }}%</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="hover">
          <div class="card-title">平均得分</div>
          <div class="card-value info">{{ summary.avgScore }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="statsList">
      <el-table-column label="人员" align="center" prop="userName" min-width="120" />
      <el-table-column label="部门" align="center" prop="deptName" min-width="150" />
      <el-table-column label="任务总量" align="center" prop="totalCount" min-width="100" />
      <el-table-column label="已完成" align="center" prop="completedCount" min-width="100" />
      <el-table-column label="准时率" align="center" prop="onTimeRate" min-width="100">
        <template #default="scope">
          <el-progress
            :percentage="Number(scope.row.onTimeRate || 0)"
            :status="Number(scope.row.onTimeRate || 0) < 60 ? 'exception' : 'success'"
          />
        </template>
      </el-table-column>
      <el-table-column label="平均得分" align="center" prop="avgScore" min-width="100">
        <template #default="scope">
          <span>{{ formatScore(scope.row.avgScore) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="能力标签" align="center" prop="abilityLabel" min-width="160">
        <template #default="scope">
          <el-tag v-if="scope.row.abilityLabel" type="success">擅长{{ scope.row.abilityLabel }}</el-tag>
          <el-tag v-else type="info">待形成</el-tag>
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
  </div>
</template>

<script setup name="BizTaskStats">
import { listTaskStats } from '@/api/task/stats'

const { proxy } = getCurrentInstance()

const statsList = ref([])
const loading = ref(true)
const showSearch = ref(true)
const total = ref(0)
const summary = ref({
  totalUsers: 0,
  completedTotal: 0,
  avgOnTimeRate: 0,
  avgScore: 0
})

const data = reactive({
  queryParams: {
    pageNum: 1,
    pageSize: 10,
    userName: undefined
  }
})

const { queryParams } = toRefs(data)

function getList() {
  loading.value = true
  listTaskStats(queryParams.value).then(res => {
    statsList.value = res.rows
    total.value = res.total
    loading.value = false
  })
  loadSummary()
}

function handleQuery() {
  queryParams.value.pageNum = 1
  getList()
}

function resetQuery() {
  proxy.resetForm('queryRef')
  handleQuery()
}

function formatRate(val) {
  if (val === undefined || val === null) return '0%'
  return `${val}%`
}

function formatScore(val) {
  if (val === undefined || val === null) return '-'
  return Number(val).toFixed(1)
}

function loadSummary() {
  const params = { ...queryParams.value, pageNum: 1, pageSize: 1000 }
  listTaskStats(params).then(res => {
    const list = res.rows || []
    const totalUsers = list.length
    const completedTotal = list.reduce((sum, item) => sum + Number(item.completedCount || 0), 0)
    const avgOnTimeRate = totalUsers
      ? (list.reduce((sum, item) => sum + Number(item.onTimeRate || 0), 0) / totalUsers).toFixed(1)
      : 0
    const avgScore = totalUsers
      ? (list.reduce((sum, item) => sum + Number(item.avgScore || 0), 0) / totalUsers).toFixed(1)
      : 0
    summary.value = {
      totalUsers,
      completedTotal,
      avgOnTimeRate,
      avgScore
    }
  })
}

getList()
</script>

<style scoped>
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
.card-value.info {
  color: #409eff;
}
</style>
