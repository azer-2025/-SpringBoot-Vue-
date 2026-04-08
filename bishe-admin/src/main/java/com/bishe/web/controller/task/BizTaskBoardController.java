package com.bishe.web.controller.task;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.system.domain.BizTask;
import com.bishe.system.service.IBizTaskService;

/**
 * Task board controller.
 */
@RestController
@RequestMapping("/task/board")
public class BizTaskBoardController extends BaseController
{
    @Autowired
    private IBizTaskService taskService;

    @PreAuthorize("@ss.hasPermi('task:board:view')")
    @GetMapping("/summary")
    public AjaxResult summary(BizTask task)
    {
        return AjaxResult.success(taskService.selectBoardSummary(task));
    }

    @GetMapping("/personal")
    public AjaxResult personal()
    {
        return AjaxResult.success(taskService.selectPersonalSummary());
    }

    @GetMapping("/config")
    public AjaxResult config()
    {
        return AjaxResult.success(taskService.selectTaskConfig());
    }

    @GetMapping("/review")
    public AjaxResult review(BizTask task)
    {
        return AjaxResult.success(taskService.selectReviewSummary(task));
    }
}
