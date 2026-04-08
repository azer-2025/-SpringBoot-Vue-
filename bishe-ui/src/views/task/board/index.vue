<template>
  <div class="app-container">
    <el-row :gutter="16" class="mb12">
      <el-col :span="4">
        <el-card shadow="hover">
          <div class="card-title">任务总量</div>
          <div class="card-value">{{ summary.total || 0 }}</div>
        </el-card>
      </el-col>
      <el-col :span="4">
        <el-card shadow="hover">
          <div class="card-title">已完成</div>
          <div class="card-value success">{{ summary.completed || 0 }}</div>
        </el-card>
      </el-col>
      <el-col :span="4">
        <el-card shadow="hover">
          <div class="card-title">待处理</div>
          <div class="card-value">{{ summary.pending || 0 }}</div>
        </el-card>
      </el-col>
      <el-col :span="4">
        <el-card shadow="hover">
          <div class="card-title">即将到期</div>
          <div class="card-value warning">{{ summary.dueSoon || 0 }}</div>
        </el-card>
      </el-col>
      <el-col :span="4">
        <el-card shadow="hover">
          <div class="card-title">已逾期</div>
          <div class="card-value danger">{{ summary.overdue || 0 }}</div>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16">
      <el-col :span="12">
        <el-card shadow="never">
          <template #header>
            <span>即将到期任务</span>
          </template>
          <el-table :data="summary.dueSoonList || []" size="small">
            <el-table-column label="任务名称" prop="taskName" :show-overflow-tooltip="true" />
            <el-table-column label="执行人" prop="executorName" width="120" />
            <el-table-column label="截止时间" prop="dueTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
      <el-col :span="12">
        <el-card shadow="never">
          <template #header>
            <span>逾期任务</span>
          </template>
          <el-table :data="summary.overdueList || []" size="small">
            <el-table-column label="任务名称" prop="taskName" :show-overflow-tooltip="true" />
            <el-table-column label="执行人" prop="executorName" width="120" />
            <el-table-column label="截止时间" prop="dueTime" width="160">
              <template #default="scope">
                <span>{{ parseTime(scope.row.dueTime, '{y}-{m}-{d} {h}:{i}') }}</span>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
    </el-row>

    <el-row :gutter="16" class="mt12">
      <el-col :span="24">
        <el-card shadow="never">
          <template #header>
            <span>部门完成率与逾期分布</span>
          </template>
          <el-table :data="summary.deptStats || []" size="small">
            <el-table-column label="部门" prop="deptName" min-width="140" />
            <el-table-column label="任务总量" prop="totalCount" width="100" />
            <el-table-column label="完成率" prop="completionRate" min-width="160">
              <template #default="scope">
                <el-progress :percentage="Number(scope.row.completionRate || 0)" />
              </template>
            </el-table-column>
            <el-table-column label="逾期数" prop="overdueCount" width="100" />
            <el-table-column label="逾期率" prop="overdueRate" min-width="160">
              <template #default="scope">
                <el-progress :percentage="Number(scope.row.overdueRate || 0)" status="exception" />
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup name="BizTaskBoard">
import { getBoardSummary } from '@/api/task/board'

const summary = ref({})

function loadSummary() {
  getBoardSummary().then(res => {
    summary.value = res.data || {}
  })
}

loadSummary()
</script>

<style scoped>
.card-title {
  font-size: 14px;
  color: #909399;
}
.card-value {
  font-size: 26px;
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
.mt12 {
  margin-top: 12px;
}
</style>
