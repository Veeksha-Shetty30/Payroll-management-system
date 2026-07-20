package com.payroll.controller;

import com.payroll.model.PayrollRequest;
import com.payroll.service.PayrollRequestService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.time.LocalDate;

@Controller
@RequestMapping("/payrollrequests")
public class PayrollRequestController {

    private final PayrollRequestService requestService;

    public PayrollRequestController(PayrollRequestService requestService) {
        this.requestService = requestService;
    }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("requests", requestService.getAllRequests());
        return "payroll-requests/list";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("request", new PayrollRequest());
        return "payroll-requests/form";
    }

    @PostMapping("/add")
    public String submitRequest(@ModelAttribute PayrollRequest request, RedirectAttributes ra) {
        request.setRequestDate(LocalDate.now());
        request.setStatus(PayrollRequest.RequestStatus.PENDING);
        requestService.save(request);
        ra.addFlashAttribute("success", "Payroll request submitted successfully.");
        return "redirect:/payroll-requests";
    }

    @GetMapping("/approve/{id}")
    public String approve(@PathVariable Long id, RedirectAttributes ra) {
        requestService.approve(id);
        ra.addFlashAttribute("success", "Payroll request approved.");
        return "redirect:/payroll-requests";
    }

    @GetMapping("/reject/{id}")
    public String reject(@PathVariable Long id, RedirectAttributes ra) {
        requestService.reject(id);
        ra.addFlashAttribute("success", "Payroll request rejected.");
        return "redirect:/payroll-requests";
    }
}

