package com.bishe.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Ability label for executor based on history.
 */
public class BizTaskAbility extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    private Long userId;
    private String bestType;
    private Double avgScore;
    private Long taskCount;
    private String bestTypeLabel;

    public Long getUserId()
    {
        return userId;
    }

    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public String getBestType()
    {
        return bestType;
    }

    public void setBestType(String bestType)
    {
        this.bestType = bestType;
    }

    public Double getAvgScore()
    {
        return avgScore;
    }

    public void setAvgScore(Double avgScore)
    {
        this.avgScore = avgScore;
    }

    public Long getTaskCount()
    {
        return taskCount;
    }

    public void setTaskCount(Long taskCount)
    {
        this.taskCount = taskCount;
    }

    public String getBestTypeLabel()
    {
        return bestTypeLabel;
    }

    public void setBestTypeLabel(String bestTypeLabel)
    {
        this.bestTypeLabel = bestTypeLabel;
    }

    @Override
    public String toString()
    {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("userId", getUserId())
            .append("bestType", getBestType())
            .append("avgScore", getAvgScore())
            .append("taskCount", getTaskCount())
            .append("bestTypeLabel", getBestTypeLabel())
            .toString();
    }
}
