package com.bishe.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Task statistics per executor.
 */
public class BizTaskStats extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    private Long userId;
    private String userName;
    private String deptName;
    private Long totalCount;
    private Long completedCount;
    private Long onTimeCount;
    private Double avgScore;
    private Double onTimeRate;
    private String bestType;
    private String abilityLabel;

    public Long getUserId()
    {
        return userId;
    }

    public void setUserId(Long userId)
    {
        this.userId = userId;
    }

    public String getUserName()
    {
        return userName;
    }

    public void setUserName(String userName)
    {
        this.userName = userName;
    }

    public String getDeptName()
    {
        return deptName;
    }

    public void setDeptName(String deptName)
    {
        this.deptName = deptName;
    }

    public Long getTotalCount()
    {
        return totalCount;
    }

    public void setTotalCount(Long totalCount)
    {
        this.totalCount = totalCount;
    }

    public Long getCompletedCount()
    {
        return completedCount;
    }

    public void setCompletedCount(Long completedCount)
    {
        this.completedCount = completedCount;
    }

    public Long getOnTimeCount()
    {
        return onTimeCount;
    }

    public void setOnTimeCount(Long onTimeCount)
    {
        this.onTimeCount = onTimeCount;
    }

    public Double getAvgScore()
    {
        return avgScore;
    }

    public void setAvgScore(Double avgScore)
    {
        this.avgScore = avgScore;
    }

    public Double getOnTimeRate()
    {
        return onTimeRate;
    }

    public void setOnTimeRate(Double onTimeRate)
    {
        this.onTimeRate = onTimeRate;
    }

    public String getBestType()
    {
        return bestType;
    }

    public void setBestType(String bestType)
    {
        this.bestType = bestType;
    }

    public String getAbilityLabel()
    {
        return abilityLabel;
    }

    public void setAbilityLabel(String abilityLabel)
    {
        this.abilityLabel = abilityLabel;
    }

    @Override
    public String toString()
    {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("userId", getUserId())
            .append("userName", getUserName())
            .append("deptName", getDeptName())
            .append("totalCount", getTotalCount())
            .append("completedCount", getCompletedCount())
            .append("onTimeCount", getOnTimeCount())
            .append("avgScore", getAvgScore())
            .append("onTimeRate", getOnTimeRate())
            .append("bestType", getBestType())
            .append("abilityLabel", getAbilityLabel())
            .toString();
    }
}
