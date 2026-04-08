import request from '@/utils/request'

// Query task stats
export function listTaskStats(query) {
  return request({
    url: '/task/stats/list',
    method: 'get',
    params: query
  })
}

// Query ability labels
export function listAbility() {
  return request({
    url: '/task/stats/ability',
    method: 'get'
  })
}
