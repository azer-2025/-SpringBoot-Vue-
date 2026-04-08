import request from '@/utils/request'

// Task board summary
export function getBoardSummary() {
  return request({
    url: '/task/board/summary',
    method: 'get'
  })
}

// Personal task summary for current user
export function getPersonalSummary() {
  return request({
    url: '/task/board/personal',
    method: 'get'
  })
}

// Pending review summary for managers/admin
export function getReviewSummary() {
  return request({
    url: '/task/board/review',
    method: 'get'
  })
}

// Task config (soon hours)
export function getTaskConfig() {
  return request({
    url: '/task/board/config',
    method: 'get'
  })
}
