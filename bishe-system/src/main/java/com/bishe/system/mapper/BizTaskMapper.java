package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BizTask;
import com.bishe.system.domain.BizTaskAbility;
import com.bishe.system.domain.BizTaskDeptStats;
import com.bishe.system.domain.BizTaskProgress;
import com.bishe.system.domain.BizTaskReview;
import com.bishe.system.domain.BizTaskStats;

/**
 * Task management data access.
 */
public interface BizTaskMapper
{
    BizTask selectTaskById(Long taskId);

    List<BizTask> selectTaskList(BizTask task);

    int insertTask(BizTask task);

    int updateTask(BizTask task);

    int deleteTaskByIds(Long[] taskIds);

    int updateTaskProgress(BizTask task);

    int submitTask(BizTask task);

    int reviewTask(BizTask task);

    int insertTaskProgress(BizTaskProgress progress);

    List<BizTaskProgress> selectTaskProgressList(Long taskId);

    int insertTaskReview(BizTaskReview review);

    List<BizTaskReview> selectTaskReviewList(Long taskId);

    List<BizTaskStats> selectTaskStats(BizTaskStats stats);

    List<BizTaskAbility> selectTaskAbility(BizTaskAbility ability);

    List<BizTaskDeptStats> selectDeptStats(BizTaskDeptStats stats);

    Long countAllTasks(BizTask task);

    Long countReviewTasks(BizTask task);

    Long countCompletedTasks(BizTask task);

    Long countPendingTasks(BizTask task);

    Long countOverdueTasks(BizTask task);

    Long countDueSoonTasks(BizTask task);

    List<BizTask> selectReviewTasks(BizTask task);

    List<BizTask> selectOverdueTasks(BizTask task);

    List<BizTask> selectDueSoonTasks(BizTask task);
}
