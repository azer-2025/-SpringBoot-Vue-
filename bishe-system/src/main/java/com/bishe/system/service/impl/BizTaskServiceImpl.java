package com.bishe.system.service.impl;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import com.bishe.common.annotation.DataScope;
import com.bishe.common.exception.ServiceException;
import com.bishe.common.utils.DictUtils;
import com.bishe.common.utils.SecurityUtils;
import com.bishe.common.utils.StringUtils;
import com.bishe.system.domain.BizTask;
import com.bishe.system.domain.BizTaskAbility;
import com.bishe.system.domain.BizTaskDeptStats;
import com.bishe.system.domain.BizTaskProgress;
import com.bishe.system.domain.BizTaskReview;
import com.bishe.system.domain.BizTaskStats;
import com.bishe.system.mapper.BizTaskMapper;
import com.bishe.system.mapper.SysUserMapper;
import com.bishe.system.service.IBizTaskService;
import com.bishe.common.core.domain.entity.SysUser;

/**
 * Task management service implementation.
 */
@Service
public class BizTaskServiceImpl implements IBizTaskService
{
    private static final String ROLE_MANAGER = "manager";

    @Autowired
    private BizTaskMapper bizTaskMapper;

    @Autowired
    private SysUserMapper sysUserMapper;

    @Value("${task.soon-hours:24}")
    private int soonHours;

    @Override
    public BizTask selectTaskById(Long taskId)
    {
        BizTask task = bizTaskMapper.selectTaskById(taskId);
        applyTimeStatus(task);
        return task;
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public List<BizTask> selectTaskList(BizTask task)
    {
        applySoonHours(task);
        List<BizTask> list = bizTaskMapper.selectTaskList(task);
        if (list != null)
        {
            list.forEach(this::applyTimeStatus);
        }
        return list;
    }

    @Override
    public int insertTask(BizTask task)
    {
        checkPublishPermission();
        validateTaskFields(task);
        fillExecutorInfo(task);
        checkExecutorScope(task);
        checkAbilityMatch(task.getTaskType(), task.getExecutorId());
        if (StringUtils.isEmpty(task.getStatus()))
        {
            task.setStatus("0");
        }
        if (task.getProgress() == null)
        {
            task.setProgress(0);
        }
        task.setCreateBy(SecurityUtils.getUsername());
        return bizTaskMapper.insertTask(task);
    }

    @Override
    public int updateTask(BizTask task)
    {
        BizTask dbTask = bizTaskMapper.selectTaskById(task.getTaskId());
        if (dbTask == null)
        {
            throw new ServiceException("Task not found");
        }
        checkPublishPermission();
        checkManagerScopeByTask(dbTask);
        fillExecutorInfo(task);
        String taskType = StringUtils.isNotEmpty(task.getTaskType()) ? task.getTaskType() : dbTask.getTaskType();
        Long executorId = task.getExecutorId() != null ? task.getExecutorId() : dbTask.getExecutorId();
        if (executorId != null)
        {
            if (task.getDeptId() != null)
            {
                checkExecutorScope(task);
            }
            else
            {
                BizTask tmp = new BizTask();
                tmp.setExecutorId(executorId);
                fillExecutorInfo(tmp);
                checkExecutorScope(tmp);
            }
        }
        checkAbilityMatch(taskType, executorId);
        // 如果手动修改状态为“进行中”，且数据库中原进度为100%，则重置进度为0
        if ("1".equals(task.getStatus()) && dbTask.getProgress() != null && dbTask.getProgress() == 100)
        {
            task.setProgress(0);
        }
        task.setUpdateBy(SecurityUtils.getUsername());
        return bizTaskMapper.updateTask(task);
    }

    @Override
    public int deleteTaskByIds(Long[] taskIds)
    {
        for (Long taskId : taskIds)
        {
            BizTask dbTask = bizTaskMapper.selectTaskById(taskId);
            if (dbTask != null)
            {
                checkPublishPermission();
                checkManagerScopeByTask(dbTask);
            }
        }
        return bizTaskMapper.deleteTaskByIds(taskIds);
    }

    @Override
    public int updateTaskProgress(BizTaskProgress progress)
    {
        BizTask task = bizTaskMapper.selectTaskById(progress.getTaskId());
        if (task == null)
        {
            throw new ServiceException("Task not found");
        }
        checkExecutorOrAdmin(task);
        String status = progress.getStatus();
        if (StringUtils.isEmpty(status))
        {
            status = progress.getProgress() >= 100 ? "2" : "1";
        }
        // 如果进度更新请求设置状态为“进行中”，且原进度为100%，重置为当前请求进度（如果请求进度也是100则强制设为0，或根据常理判断）
        // 这里的场景通常是用户从“待审核”退回“进行中”
        if ("1".equals(status) && task.getProgress() != null && task.getProgress() == 100)
        {
            if (progress.getProgress() == null || progress.getProgress() == 100) {
                progress.setProgress(0);
            }
        }
        BizTask update = new BizTask();
        update.setTaskId(progress.getTaskId());
        update.setProgress(progress.getProgress());
        update.setStatus(status);
        update.setUpdateBy(SecurityUtils.getUsername());
        int rows = bizTaskMapper.updateTaskProgress(update);

        progress.setCreateBy(SecurityUtils.getUsername());
        bizTaskMapper.insertTaskProgress(progress);
        return rows;
    }

    @Override
    public int submitTask(Long taskId)
    {
        BizTask task = bizTaskMapper.selectTaskById(taskId);
        if (task == null)
        {
            throw new ServiceException("Task not found");
        }
        checkExecutorOrAdmin(task);
        BizTask update = new BizTask();
        update.setTaskId(taskId);
        update.setProgress(100);
        update.setStatus("2");
        update.setUpdateBy(SecurityUtils.getUsername());
        int rows = bizTaskMapper.submitTask(update);

        BizTaskProgress progress = new BizTaskProgress();
        progress.setTaskId(taskId);
        progress.setProgress(100);
        progress.setStatus("2");
        progress.setContent("Submit for review");
        progress.setCreateBy(SecurityUtils.getUsername());
        bizTaskMapper.insertTaskProgress(progress);
        return rows;
    }

    @Override
    public int reviewTask(BizTaskReview review)
    {
        BizTask task = bizTaskMapper.selectTaskById(review.getTaskId());
        if (task == null)
        {
            throw new ServiceException("Task not found");
        }
        checkReviewPermission(task);
        String status = "1".equals(review.getResult()) ? "3" : "4";
        BizTask update = new BizTask();
        update.setTaskId(review.getTaskId());
        update.setStatus(status);
        update.setScore(review.getScore());
        update.setReviewComment(review.getComment());
        update.setReviewBy(SecurityUtils.getUsername());
        update.setUpdateBy(SecurityUtils.getUsername());
        int rows = bizTaskMapper.reviewTask(update);

        review.setReviewBy(SecurityUtils.getUsername());
        bizTaskMapper.insertTaskReview(review);
        return rows;
    }

    @Override
    public List<BizTaskProgress> selectTaskProgressList(Long taskId)
    {
        return bizTaskMapper.selectTaskProgressList(taskId);
    }

    @Override
    public List<BizTaskReview> selectTaskReviewList(Long taskId)
    {
        return bizTaskMapper.selectTaskReviewList(taskId);
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public List<BizTaskStats> selectTaskStatsList(BizTaskStats stats)
    {
        List<BizTaskStats> list = bizTaskMapper.selectTaskStats(stats);
        Map<Long, BizTaskAbility> abilityMap = selectAbilityMap(stats.getParams());
        for (BizTaskStats item : list)
        {
            Long completed = item.getCompletedCount() == null ? 0L : item.getCompletedCount();
            Long onTime = item.getOnTimeCount() == null ? 0L : item.getOnTimeCount();
            if (completed > 0)
            {
                double rate = new BigDecimal(onTime)
                    .multiply(new BigDecimal(100))
                    .divide(new BigDecimal(completed), 2, RoundingMode.HALF_UP)
                    .doubleValue();
                item.setOnTimeRate(rate);
            }
            else
            {
                item.setOnTimeRate(0d);
            }
            BizTaskAbility ability = abilityMap.get(item.getUserId());
            if (ability != null)
            {
                item.setBestType(ability.getBestType());
                item.setAbilityLabel(ability.getBestTypeLabel());
            }
        }
        return list;
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public List<BizTaskAbility> selectTaskAbilityList(BizTaskAbility ability)
    {
        List<BizTaskAbility> list = bizTaskMapper.selectTaskAbility(ability);
        for (BizTaskAbility item : list)
        {
            String label = DictUtils.getDictLabel("biz_task_type", item.getBestType());
            if (StringUtils.isNotEmpty(label))
            {
                item.setBestTypeLabel(label);
            }
        }
        return list;
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public Map<String, Object> selectBoardSummary(BizTask task)
    {
        applySoonHours(task);
        Map<String, Object> result = new HashMap<>();
        result.put("total", bizTaskMapper.countAllTasks(task));
        result.put("completed", bizTaskMapper.countCompletedTasks(task));
        result.put("pending", bizTaskMapper.countPendingTasks(task));
        result.put("overdue", bizTaskMapper.countOverdueTasks(task));
        result.put("dueSoon", bizTaskMapper.countDueSoonTasks(task));
        List<BizTask> overdueList = bizTaskMapper.selectOverdueTasks(task);
        List<BizTask> dueSoonList = bizTaskMapper.selectDueSoonTasks(task);
        applyTimeStatus(overdueList);
        applyTimeStatus(dueSoonList);
        result.put("overdueList", overdueList);
        result.put("dueSoonList", dueSoonList);
        result.put("deptStats", selectDeptStatsList(new BizTaskDeptStats()));
        return result;
    }

    @Override
    public Map<String, Object> selectPersonalSummary()
    {
        BizTask task = new BizTask();
        task.setExecutorId(SecurityUtils.getUserId());
        applySoonHours(task);
        Map<String, Object> result = new HashMap<>();
        result.put("total", bizTaskMapper.countAllTasks(task));
        result.put("completed", bizTaskMapper.countCompletedTasks(task));
        result.put("pending", bizTaskMapper.countPendingTasks(task));
        result.put("overdue", bizTaskMapper.countOverdueTasks(task));
        result.put("dueSoon", bizTaskMapper.countDueSoonTasks(task));
        List<BizTask> overdueList = bizTaskMapper.selectOverdueTasks(task);
        List<BizTask> dueSoonList = bizTaskMapper.selectDueSoonTasks(task);
        applyTimeStatus(overdueList);
        applyTimeStatus(dueSoonList);
        result.put("overdueList", overdueList);
        result.put("dueSoonList", dueSoonList);
        result.put("deptStats", selectDeptStatsList(new BizTaskDeptStats()));
        return result;
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public Map<String, Object> selectReviewSummary(BizTask task)
    {
        Map<String, Object> result = new HashMap<>();
        result.put("reviewCount", bizTaskMapper.countReviewTasks(task));
        List<BizTask> reviewList = bizTaskMapper.selectReviewTasks(task);
        applyTimeStatus(reviewList);
        result.put("reviewList", reviewList);
        return result;
    }

    @Override
    public Map<String, Object> selectTaskConfig()
    {
        Map<String, Object> result = new HashMap<>();
        result.put("soonHours", getSoonHours());
        return result;
    }

    @Override
    @DataScope(deptAlias = "d", userAlias = "u")
    public List<BizTaskDeptStats> selectDeptStatsList(BizTaskDeptStats stats)
    {
        List<BizTaskDeptStats> list = bizTaskMapper.selectDeptStats(stats);
        
        // 1. 记录每个部门自身的原始数据（非汇总值）
        Map<Long, BizTaskDeptStats> originalValues = new HashMap<>();
        Map<Long, BizTaskDeptStats> statsMap = new HashMap<>();
        for (BizTaskDeptStats item : list) {
            // 创建副本记录原始值
            BizTaskDeptStats copy = new BizTaskDeptStats();
            copy.setTotalCount(item.getTotalCount() == null ? 0L : item.getTotalCount());
            copy.setCompletedCount(item.getCompletedCount() == null ? 0L : item.getCompletedCount());
            copy.setOverdueCount(item.getOverdueCount() == null ? 0L : item.getOverdueCount());
            originalValues.put(item.getDeptId(), copy);
            
            statsMap.put(item.getDeptId(), item);
        }

        // 2. 将每个部门的原始数据累加到其所有父级
        for (BizTaskDeptStats item : list) {
            BizTaskDeptStats original = originalValues.get(item.getDeptId());
            if (original.getTotalCount() == 0 && original.getCompletedCount() == 0 && original.getOverdueCount() == 0) {
                continue;
            }
            
            Long pid = item.getParentId();
            while (pid != null && pid != 0) {
                BizTaskDeptStats parent = statsMap.get(pid);
                if (parent != null) {
                    parent.setTotalCount((parent.getTotalCount() == null ? 0L : parent.getTotalCount()) + original.getTotalCount());
                    parent.setCompletedCount((parent.getCompletedCount() == null ? 0L : parent.getCompletedCount()) + original.getCompletedCount());
                    parent.setOverdueCount((parent.getOverdueCount() == null ? 0L : parent.getOverdueCount()) + original.getOverdueCount());
                    pid = parent.getParentId();
                } else {
                    break;
                }
            }
        }

        // 3. 计算最终比率
        for (BizTaskDeptStats item : list)
        {
            long total = item.getTotalCount() == null ? 0L : item.getTotalCount();
            long completed = item.getCompletedCount() == null ? 0L : item.getCompletedCount();
            long overdue = item.getOverdueCount() == null ? 0L : item.getOverdueCount();
            if (total > 0)
            {
                double completionRate = new BigDecimal(completed)
                    .multiply(new BigDecimal(100))
                    .divide(new BigDecimal(total), 2, RoundingMode.HALF_UP)
                    .doubleValue();
                double overdueRate = new BigDecimal(overdue)
                    .multiply(new BigDecimal(100))
                    .divide(new BigDecimal(total), 2, RoundingMode.HALF_UP)
                    .doubleValue();
                item.setCompletionRate(completionRate);
                item.setOverdueRate(overdueRate);
            }
            else
            {
                item.setCompletionRate(0d);
                item.setOverdueRate(0d);
            }
        }
        return list;
    }

    private void fillExecutorInfo(BizTask task)
    {
        if (task == null || task.getExecutorId() == null)
        {
            return;
        }
        SysUser user = sysUserMapper.selectUserById(task.getExecutorId());
        if (user != null)
        {
            task.setExecutorName(user.getNickName());
            task.setDeptId(user.getDeptId());
        }
    }

    private void applyTimeStatus(BizTask task)
    {
        if (task == null)
        {
            return;
        }
        if ("3".equals(task.getStatus()) || "5".equals(task.getStatus()))
        {
            task.setTimeStatus("done");
            return;
        }
        Date dueTime = task.getDueTime();
        if (dueTime == null)
        {
            task.setTimeStatus("normal");
            return;
        }
        long diff = dueTime.getTime() - System.currentTimeMillis();
        if (diff < 0)
        {
            task.setTimeStatus("overdue");
        }
        else if (diff <= getSoonThresholdMs())
        {
            task.setTimeStatus("soon");
        }
        else
        {
            task.setTimeStatus("normal");
        }
    }

    private void applySoonHours(BizTask task)
    {
        if (task == null)
        {
            return;
        }
        task.getParams().put("soonHours", getSoonHours());
    }

    private long getSoonThresholdMs()
    {
        return getSoonHours() * 60L * 60L * 1000L;
    }

    private int getSoonHours()
    {
        return soonHours > 0 ? soonHours : 24;
    }

    private void applyTimeStatus(List<BizTask> list)
    {
        if (list == null)
        {
            return;
        }
        list.forEach(this::applyTimeStatus);
    }

    private void checkExecutorOrAdmin(BizTask task)
    {
        if (SecurityUtils.isAdmin() || SecurityUtils.hasRole(ROLE_MANAGER))
        {
            return;
        }
        if (task.getExecutorId() == null || !task.getExecutorId().equals(SecurityUtils.getUserId()))
        {
            throw new ServiceException("No permission to operate this task");
        }
    }

    private void checkPublishPermission()
    {
        if (SecurityUtils.isAdmin() || SecurityUtils.hasRole(ROLE_MANAGER))
        {
            return;
        }
        throw new ServiceException("仅管理员或部门主管可发布任务");
    }

    private void checkReviewPermission(BizTask task)
    {
        if (SecurityUtils.isAdmin())
        {
            return;
        }
        if (SecurityUtils.hasRole(ROLE_MANAGER))
        {
            checkManagerScopeByTask(task);
            return;
        }
        throw new ServiceException("仅管理员或部门主管可审核任务");
    }

    private void checkExecutorScope(BizTask task)
    {
        if (SecurityUtils.isAdmin())
        {
            return;
        }
        if (SecurityUtils.hasRole(ROLE_MANAGER))
        {
            Long deptId = SecurityUtils.getDeptId();
            if (task.getDeptId() == null || !deptId.equals(task.getDeptId()))
            {
                throw new ServiceException("仅可给本部门成员派发任务");
            }
        }
    }

    private void checkManagerScopeByTask(BizTask task)
    {
        if (SecurityUtils.isAdmin())
        {
            return;
        }
        if (SecurityUtils.hasRole(ROLE_MANAGER))
        {
            Long deptId = SecurityUtils.getDeptId();
            if (task.getDeptId() != null)
            {
                if (!deptId.equals(task.getDeptId()))
                {
                    throw new ServiceException("仅可管理本部门任务");
                }
            }
            else if (task.getExecutorId() != null)
            {
                SysUser user = sysUserMapper.selectUserById(task.getExecutorId());
                if (user == null || !deptId.equals(user.getDeptId()))
                {
                    throw new ServiceException("仅可管理本部门任务");
                }
            }
        }
    }

    private void validateTaskFields(BizTask task)
    {
        if (task == null)
        {
            throw new ServiceException("任务不能为空");
        }
        if (StringUtils.isEmpty(task.getTaskName()))
        {
            throw new ServiceException("任务名称不能为空");
        }
        if (StringUtils.isEmpty(task.getTaskType()))
        {
            throw new ServiceException("任务类型不能为空");
        }
        if (StringUtils.isEmpty(task.getPriority()))
        {
            throw new ServiceException("任务优先级不能为空");
        }
        if (task.getExecutorId() == null)
        {
            throw new ServiceException("执行人不能为空");
        }
    }

    private void checkAbilityMatch(String taskType, Long executorId)
    {
        if (SecurityUtils.isAdmin())
        {
            return;
        }
        if (StringUtils.isEmpty(taskType) || executorId == null)
        {
            return;
        }
        BizTaskAbility ability = getAbilityByUserId(executorId);
        if (ability == null || StringUtils.isEmpty(ability.getBestType()))
        {
            return;
        }
        if (!taskType.equals(ability.getBestType()))
        {
            String label = ability.getBestTypeLabel();
            String message = StringUtils.isNotEmpty(label) ? ("执行人擅长" + label + "，请匹配对应类型任务") : "执行人能力画像与任务类型不匹配";
            throw new ServiceException(message);
        }
    }

    private BizTaskAbility getAbilityByUserId(Long userId)
    {
        BizTaskAbility ability = new BizTaskAbility();
        ability.setUserId(userId);
        List<BizTaskAbility> list = bizTaskMapper.selectTaskAbility(ability);
        if (list == null || list.isEmpty())
        {
            return null;
        }
        BizTaskAbility result = list.get(0);
        String label = DictUtils.getDictLabel("biz_task_type", result.getBestType());
        if (StringUtils.isNotEmpty(label))
        {
            result.setBestTypeLabel(label);
        }
        return result;
    }

    private Map<Long, BizTaskAbility> selectAbilityMap(Map<String, Object> params)
    {
        BizTaskAbility ability = new BizTaskAbility();
        if (params != null && !params.isEmpty())
        {
            ability.getParams().putAll(params);
        }
        List<BizTaskAbility> list = bizTaskMapper.selectTaskAbility(ability);
        for (BizTaskAbility item : list)
        {
            String label = DictUtils.getDictLabel("biz_task_type", item.getBestType());
            if (StringUtils.isNotEmpty(label))
            {
                item.setBestTypeLabel(label);
            }
        }
        return list.stream().collect(Collectors.toMap(BizTaskAbility::getUserId, item -> item, (a, b) -> a));
    }
}
