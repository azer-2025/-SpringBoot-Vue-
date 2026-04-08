package com.bishe.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Task statistics per department.
 */
public class BizTaskDeptStats extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    private Long deptId;
    private Long parentId;
    private String deptName;
    private Long totalCount;
    private Long completedCount;
    private Long overdueCount;
    private Double completionRate;
    private Double overdueRate;

    public Long getDeptId()
    {
        return deptId;
    }

    public void setDeptId(Long deptId)
    {
        this.deptId = deptId;
    }

    public Long getParentId()
    {
        return parentId;
    }

    public void setParentId(Long parentId)
    {
        this.parentId = parentId;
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

    public Long getOverdueCount()
    {
        return overdueCount;
    }

    public void setOverdueCount(Long overdueCount)
    {
        this.overdueCount = overdueCount;
    }

    public Double getCompletionRate()
    {
        return completionRate;
    }

    public void setCompletionRate(Double completionRate)
    {
        this.completionRate = completionRate;
    }

    public Double getOverdueRate()
    {
        return overdueRate;
    }

    public void setOverdueRate(Double overdueRate)
    {
        this.overdueRate = overdueRate;
    }

    @Override
    public String toString()
    {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
            .append("deptId", getDeptId())
            .append("deptName", getDeptName())
            .append("totalCount", getTotalCount())
            .append("completedCount", getCompletedCount())
            .append("overdueCount", getOverdueCount())
            .append("completionRate", getCompletionRate())
            .append("overdueRate", getOverdueRate())
            .toString();
    }
}
