package com.payroll.controller;

import com.payroll.model.Department;
import com.payroll.service.DepartmentService;
import com.payroll.service.EmployeeService;
import com.payroll.service.PayslipService;
import com.payroll.service.PayrollRequestService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller

public class HomeController {

    private final DepartmentService departmentService;
    private final EmployeeService employeeService;
    private final PayslipService payslipService;
    //private final PayrollRequestService requestService;

    public HomeController(DepartmentService departmentService, EmployeeService employeeService,
                          PayslipService payslipService, PayrollRequestService requestService) {
        this.departmentService = departmentService;
        this.employeeService = employeeService;
        this.payslipService = payslipService;
        //this.requestService = requestService;
    }

    @GetMapping("/")
    public String dashboard(Model model) {
        model.addAttribute("totalDepartments", departmentService.countAll());
        model.addAttribute("activeDepartments", departmentService.countByStatus(Department.DepartmentStatus.ACTIVE));
        model.addAttribute("totalEmployees", employeeService.countAll());
        model.addAttribute("issuedPayslips", payslipService.countIssued());
        //model.addAttribute("pendingRequests", requestService.countPending());
        return "index";
    }
}

