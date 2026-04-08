package com.bishe.web.controller.task;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.system.domain.BizTaskAbility;
import com.bishe.system.domain.BizTaskStats;
import com.bishe.system.service.IBizTaskService;

/**
 * Task statistics controller.
 */
@RestController
@RequestMapping("/task/stats")
public class BizTaskStatsController extends BaseController
{
    @Autowired
    private IBizTaskService taskService;

    @PreAuthorize("@ss.hasPermi('task:stats:list')")
    @GetMapping("/list")
    public TableDataInfo list(BizTaskStats stats)
    {
        startPage();
        List<BizTaskStats> list = taskService.selectTaskStatsList(stats);
        return getDataTable(list);
    }

    @GetMapping("/ability")
    public AjaxResult ability()
    {
        return AjaxResult.success(taskService.selectTaskAbilityList(new BizTaskAbility()));
    }
}
