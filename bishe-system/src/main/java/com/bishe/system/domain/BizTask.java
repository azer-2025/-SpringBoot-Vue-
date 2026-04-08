package com.bishe.system.domain;

import java.util.Date;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * Task entity for business task management.
 */
public class BizTask extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Task ID */
    @Excel(name = "Task ID")
    private Long taskId;

    /** Task name */
    @Excel(name = "Task Name")
    private String taskName;

    /** Task description */
    @Excel(name = "Task Content")
    private String taskContent;

    /** Task type (dict: biz_task_type) */
    @Excel(name = "Task Type", dictType = "biz_task_type")
    private String taskType;

    /** Priority (dict: biz_task_priority) */
    @Excel(name = "Priority", dictType = "biz_task_priority")
    private String priority;

    /** Status (dict: biz_task_status) */
    @Excel(name = "Status", dictType = "biz_task_status")
    private String status;

    /** Progress 0-100 */
    @Excel(name = "Progress")
    private Integer progress;

    /** Executor user id */
    private Long executorId;

    /** Executor display name */
    @Excel(name = "Executor")
    private String executorName;

    /** Executor login name */
    private String executorUserName;

    /** Executor dept id */
    private Long deptId;

    /** Executor dept name */
    private String deptName;

    /** Due time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Due Time", dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date dueTime;

    /** Submit time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Submit Time", dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date submitTime;

    /** Finish time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Finish Time", dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date finishTime;

    /** Review score */
    @Excel(name = "Score")
    private Integer score;

    /** Review comment */
    private String reviewComment;

    /** Review by */
    private String reviewBy;

    /** Derived time status: normal/soon/overdue/done */
    private String timeStatus;

    public Long getTaskId()
    {
        return taskId;
    }

    public void setTaskId(Long taskId)
    {
        this.taskId = taskId;
    }

    public String getTaskName()
    {
        return taskName;
    }

    public void setTaskName(String taskName)
    {
        this.taskName = taskName;
    }

    public String getTaskContent()
    {
        return taskContent;
    }

    public void setTaskContent(String taskContent)
    {
        this.taskContent = taskContent;
    }

    public String getTaskType()
    {
        return taskType;
    }

    public void setTaskType(String taskType)
    {
        this.taskType = taskType;
    }

    public String getPriority()
    {
        return priority;
    }

    public void setPriority(String priority)
    {
        this.priority = priority;
    }

    public String getStatus()
    {
        return status;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public Integer getProgress()
    {
        return progress;
    }

    public void setProgress(Integer progress)
    {
        this.progress = progress;
    }

    public Long getExecutorId()
    {
        return executorId;
    }

    public void setExecutorId(Long executorId)
    {
        this.executorId = executorId;
    }

    public String getExecutorName()
    {
        return executorName;
    }

    public void setExecutorName(String executorName)
    {
        this.executorName = executorName;
    }

    public String getExecutorUserName()
    {
        return executorUserName;
    }

    public void setExecutorUserName(String executorUserName)
    {
        this.executorUserName = executorUserName;
    }

    public Long getDeptId()
    {
        return deptId;
    }

    public void setDeptId(Long deptId)
    {
        this.deptId = deptId;
    }

    public String getDeptName()
    {
        return deptName;
    }

    public void setDeptName(String deptName)
    {
        this.deptName = deptName;
    }

    public Date getDueTime()
    {
        return dueTime;
    }

    public void setDueTime(Date dueTime)
    {
        this.dueTime = dueTime;
    }

    public Date getSubmitTime()
    {
        return submitTime;
    }

    public void setSubmitTime(Date submitTime)
    {
        this.submitTime = submitTime;
    }

    public Date getFinishTime()
    {
        return finishTime;
    }

    public void setFinishTime(Date finishTime)
    {
        this.finishTime = finishTime;
    }

    public Integer getScore()
    {
        return score;
    }

    public void setScore(Integer score)
    {
        this.score = score;
    }

    public String getReviewComment()
    {
        return reviewComment;
    }

    public void setReviewComment(String reviewComment)
    {
        this.reviewComment = reviewComment;
    }

    public String getReviewBy()
    {
        return reviewBy;
    }

    public void setReviewBy(String reviewBy)
    {
        this.reviewBy = reviewBy;
    }

    public String getTimeStatus()
    {
        return timeStatus;
    }

    public void setTimeStatus(String timeStatus)
    {
        this.timeStatus = timeStatus;
    }

    @Override
    public String toString()
    {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("taskId", getTaskId())
            .append("taskName", getTaskName())
            .append("taskContent", getTaskContent())
            .append("taskType", getTaskType())
            .append("priority", getPriority())
            .append("status", getStatus())
            .append("progress", getProgress())
            .append("executorId", getExecutorId())
            .append("executorName", getExecutorName())
            .append("executorUserName", getExecutorUserName())
            .append("deptId", getDeptId())
            .append("deptName", getDeptName())
            .append("dueTime", getDueTime())
            .append("submitTime", getSubmitTime())
            .append("finishTime", getFinishTime())
            .append("score", getScore())
            .append("reviewComment", getReviewComment())
            .append("reviewBy", getReviewBy())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .append("timeStatus", getTimeStatus())
            .toString();
    }
}
