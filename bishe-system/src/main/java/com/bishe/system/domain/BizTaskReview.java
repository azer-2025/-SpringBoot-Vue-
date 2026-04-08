package com.bishe.system.domain;

import java.util.Date;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * Task review record.
 */
public class BizTaskReview extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Review ID */
    private Long reviewId;

    /** Task ID */
    private Long taskId;

    /** Score */
    @Excel(name = "Score")
    private Integer score;

    /** Result (dict: biz_review_result) */
    @Excel(name = "Result", dictType = "biz_review_result")
    private String result;

    /** Comment */
    @Excel(name = "Comment")
    private String comment;

    /** Review by */
    private String reviewBy;

    /** Review time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Review Time", dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date reviewTime;

    public Long getReviewId()
    {
        return reviewId;
    }

    public void setReviewId(Long reviewId)
    {
        this.reviewId = reviewId;
    }

    public Long getTaskId()
    {
        return taskId;
    }

    public void setTaskId(Long taskId)
    {
        this.taskId = taskId;
    }

    public Integer getScore()
    {
        return score;
    }

    public void setScore(Integer score)
    {
        this.score = score;
    }

    public String getResult()
    {
        return result;
    }

    public void setResult(String result)
    {
        this.result = result;
    }

    public String getComment()
    {
        return comment;
    }

    public void setComment(String comment)
    {
        this.comment = comment;
    }

    public String getReviewBy()
    {
        return reviewBy;
    }

    public void setReviewBy(String reviewBy)
    {
        this.reviewBy = reviewBy;
    }

    public Date getReviewTime()
    {
        return reviewTime;
    }

    public void setReviewTime(Date reviewTime)
    {
        this.reviewTime = reviewTime;
    }

    @Override
    public String toString()
    {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("reviewId", getReviewId())
            .append("taskId", getTaskId())
            .append("score", getScore())
            .append("result", getResult())
            .append("comment", getComment())
            .append("reviewBy", getReviewBy())
            .append("reviewTime", getReviewTime())
            .toString();
    }
}
