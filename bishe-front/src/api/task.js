import request from '@/utils/request'

// 查询任务列表
export function listTask(query) {
  return request({
    url: '/task/task/list',
    method: 'get',
    params: query
  })
}

// 获取个人任务统计
export function getPersonalSummary() {
  return request({
    url: '/task/board/personal',
    method: 'get'
  })
}

// 获取看板配置（如即将到期小时数）
export function getTaskConfig() {
  return request({
    url: '/task/board/config',
    method: 'get'
  })
}

// 查询能力画像
export function listAbility() {
  return request({
    url: '/task/stats/ability',
    method: 'get'
  })
}

// 提交审核
export function submitTask(taskId) {
  return request({
    url: '/task/task/submit/' + taskId,
    method: 'put'
  })
}

// 导出任务记录
export function exportTask(query) {
  return request({
    url: '/task/task/export',
    method: 'post',
    params: query
  })
}
