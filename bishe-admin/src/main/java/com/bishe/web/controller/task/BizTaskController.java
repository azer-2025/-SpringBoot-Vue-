package com.bishe.web.controller.task;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bishe.common.annotation.Log;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.common.enums.BusinessType;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.system.domain.BizTask;
import com.bishe.system.domain.BizTaskProgress;
import com.bishe.system.domain.BizTaskReview;
import com.bishe.system.service.IBizTaskService;

/**
 * Task management controller.
 */
@RestController
@RequestMapping("/task/task")
public class BizTaskController extends BaseController
{
    @Autowired
    private IBizTaskService taskService;

    @GetMapping("/list")
    public TableDataInfo list(BizTask task)
    {
        startPage();
        List<BizTask> list = taskService.selectTaskList(task);
        return getDataTable(list);
    }

    @Log(title = "Task", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BizTask task)
    {
        List<BizTask> list = taskService.selectTaskList(task);
        ExcelUtil<BizTask> util = new ExcelUtil<BizTask>(BizTask.class);
        util.exportExcel(response, list, "Task data");
    }

    @GetMapping(value = "/{taskId}")
    public AjaxResult getInfo(@PathVariable Long taskId)
    {
        return success(taskService.selectTaskById(taskId));
    }

    @Log(title = "Task", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BizTask task)
    {
        return toAjax(taskService.insertTask(task));
    }

    @Log(title = "Task", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BizTask task)
    {
        return toAjax(taskService.updateTask(task));
    }

    @Log(title = "Task", businessType = BusinessType.DELETE)
    @DeleteMapping("/{taskIds}")
    public AjaxResult remove(@PathVariable Long[] taskIds)
    {
        return toAjax(taskService.deleteTaskByIds(taskIds));
    }

    @Log(title = "Task", businessType = BusinessType.UPDATE)
    @PutMapping("/submit/{taskId}")
    public AjaxResult submit(@PathVariable Long taskId)
    {
        return toAjax(taskService.submitTask(taskId));
    }

    @Log(title = "Task", businessType = BusinessType.UPDATE)
    @PutMapping("/progress")
    public AjaxResult updateProgress(@RequestBody BizTaskProgress progress)
    {
        return toAjax(taskService.updateTaskProgress(progress));
    }

    @Log(title = "Task", businessType = BusinessType.INSERT)
    @PostMapping("/review")
    public AjaxResult review(@RequestBody BizTaskReview review)
    {
        return toAjax(taskService.reviewTask(review));
    }

    @PreAuthorize("@ss.hasPermi('task:task:list')")
    @GetMapping("/progress/{taskId}")
    public AjaxResult progressList(@PathVariable Long taskId)
    {
        return success(taskService.selectTaskProgressList(taskId));
    }

    @PreAuthorize("@ss.hasPermi('task:task:list')")
    @GetMapping("/review/{taskId}")
    public AjaxResult reviewList(@PathVariable Long taskId)
    {
        return success(taskService.selectTaskReviewList(taskId));
    }
}
