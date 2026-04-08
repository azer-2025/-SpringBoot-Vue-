package com.bishe.system.service;

import java.util.List;
import java.util.Map;
import com.bishe.system.domain.BizTask;
import com.bishe.system.domain.BizTaskAbility;
import com.bishe.system.domain.BizTaskDeptStats;
import com.bishe.system.domain.BizTaskProgress;
import com.bishe.system.domain.BizTaskReview;
import com.bishe.system.domain.BizTaskStats;

/**
 * Task management service.
 */
public interface IBizTaskService
{
    BizTask selectTaskById(Long taskId);

    List<BizTask> selectTaskList(BizTask task);

    int insertTask(BizTask task);

    int updateTask(BizTask task);

    int deleteTaskByIds(Long[] taskIds);

    int updateTaskProgress(BizTaskProgress progress);

    int submitTask(Long taskId);

    int reviewTask(BizTaskReview review);

    List<BizTaskProgress> selectTaskProgressList(Long taskId);

    List<BizTaskReview> selectTaskReviewList(Long taskId);

    List<BizTaskStats> selectTaskStatsList(BizTaskStats stats);

    List<BizTaskAbility> selectTaskAbilityList(BizTaskAbility ability);

    Map<String, Object> selectBoardSummary(BizTask task);

    Map<String, Object> selectPersonalSummary();

    Map<String, Object> selectReviewSummary(BizTask task);

    Map<String, Object> selectTaskConfig();

    List<BizTaskDeptStats> selectDeptStatsList(BizTaskDeptStats stats);
}
