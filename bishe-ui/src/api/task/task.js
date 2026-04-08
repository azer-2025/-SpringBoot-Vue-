import request from '@/utils/request'
import { parseStrEmpty } from "@/utils/ruoyi";

// Query task list
export function listTask(query) {
  return request({
    url: '/task/task/list',
    method: 'get',
    params: query
  })
}

// Query task detail
export function getTask(taskId) {
  return request({
    url: '/task/task/' + parseStrEmpty(taskId),
    method: 'get'
  })
}

// Add task
export function addTask(data) {
  return request({
    url: '/task/task',
    method: 'post',
    data: data
  })
}

// Update task
export function updateTask(data) {
  return request({
    url: '/task/task',
    method: 'put',
    data: data
  })
}

// Delete task
export function delTask(taskId) {
  return request({
    url: '/task/task/' + taskId,
    method: 'delete'
  })
}

// Export task
export function exportTask(query) {
  return request({
    url: '/task/task/export',
    method: 'post',
    params: query
  })
}

// Update progress
export function updateTaskProgress(data) {
  return request({
    url: '/task/task/progress',
    method: 'put',
    data: data
  })
}

// Submit task for review
export function submitTask(taskId) {
  return request({
    url: '/task/task/submit/' + taskId,
    method: 'put'
  })
}

// Review task
export function reviewTask(data) {
  return request({
    url: '/task/task/review',
    method: 'post',
    data: data
  })
}

// Task progress list
export function listTaskProgress(taskId) {
  return request({
    url: '/task/task/progress/' + taskId,
    method: 'get'
  })
}

// Task review list
export function listTaskReview(taskId) {
  return request({
    url: '/task/task/review/' + taskId,
    method: 'get'
  })
}
