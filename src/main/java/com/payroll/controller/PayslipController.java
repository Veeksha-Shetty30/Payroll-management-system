package com.payroll.controller;

import com.payroll.model.Department;
import com.payroll.model.Employee;
import com.payroll.model.Payslip;
import com.payroll.service.DepartmentService;
import com.payroll.service.EmployeeService;
import com.payroll.service.PayslipService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.math.BigDecimal;

@Controller
@RequestMapping("/payslips")
public class PayslipController {

    private final PayslipService payslipService;
    private final EmployeeService employeeService;
    private final DepartmentService departmentService;

    public PayslipController(PayslipService payslipService, EmployeeService employeeService,
                             DepartmentService departmentService) {
        this.payslipService = payslipService;
        this.employeeService = employeeService;
        this.departmentService = departmentService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("payslips", payslipService.getAllPayslips());
        return "payslips/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("departments", departmentService.getAllDepartments());
        return "payslips/form";
    }

    @PostMapping("/add")
    public String createPayslip(@RequestParam Long employeeId,
                                @RequestParam Long departmentId,
                                @RequestParam String basicSalary,
                                @RequestParam String deductions,
                                RedirectAttributes ra) {
        Employee employee = employeeService.getEmployeeById(employeeId).orElseThrow();
        Department department = departmentService.getDepartmentById(departmentId).orElseThrow();
        String error = payslipService.createPayslip(employee, department,
                new BigDecimal(basicSalary), new BigDecimal(deductions));
        if (error != null) {
            ra.addFlashAttribute("error", error);
            return "redirect:/payslips/add";
        }
        ra.addFlashAttribute("success", "Payslip generated successfully.");
        return "redirect:/payslips";
    }

    @GetMapping("/pay/{id}")
    public String markAsPaid(@PathVariable Long id, RedirectAttributes ra) {
        payslipService.markPaid(id);
        ra.addFlashAttribute("success", "Payslip marked as paid.");
        return "redirect:/payslips";
    }
}

