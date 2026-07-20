package com.payroll.controller;

import com.payroll.model.Department;
import com.payroll.service.DepartmentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.util.List;

@Controller
@RequestMapping("/departments")
public class DepartmentController {

    private final DepartmentService departmentService;

    public DepartmentController(DepartmentService departmentService) {
        this.departmentService = departmentService;
    }

    @GetMapping
    public String list(Model model) {
        List<Department> departments = departmentService.getAllDepartments();
        model.addAttribute("departments", departments);
        return "departments/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("department", new Department());
        model.addAttribute("statuses", Department.DepartmentStatus.values());
        return "departments/form";
    }

    @PostMapping("/add")
    public String addDepartment(@ModelAttribute Department department, RedirectAttributes ra) {
        departmentService.saveDepartment(department);
        ra.addFlashAttribute("success", "Department added successfully.");
        return "redirect:/departments";
    }

    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        model.addAttribute("department", departmentService.getDepartmentById(id).orElseThrow());
        model.addAttribute("statuses", Department.DepartmentStatus.values());
        return "departments/form";
    }

    @PostMapping("/edit/{id}")
    public String editDepartment(@PathVariable Long id, @ModelAttribute Department department, RedirectAttributes ra) {
        department.setId(id);
        departmentService.saveDepartment(department);
        ra.addFlashAttribute("success", "Department updated successfully.");
        return "redirect:/departments";
    }

    @GetMapping("/delete/{id}")
    public String deleteDepartment(@PathVariable Long id, RedirectAttributes ra) {
        departmentService.deleteDepartment(id);
        ra.addFlashAttribute("success", "Department removed.");
        return "redirect:/departments";
    }
}

