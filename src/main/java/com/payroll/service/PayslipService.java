package com.payroll.service;

import com.payroll.model.Department;
import com.payroll.model.Employee;
import com.payroll.model.Payslip;
import com.payroll.repository.PayslipRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class PayslipService {

    private final PayslipRepository payslipRepository;

    public PayslipService(PayslipRepository payslipRepository) {
        this.payslipRepository = payslipRepository;
    }

    public List<Payslip> getAllPayslips() {
        return payslipRepository.findAll();
    }

    public List<Payslip> getIssuedPayslips() {
        return payslipRepository.findByStatus(Payslip.PayslipStatus.ISSUED);
    }

    public long countIssued() {
        return payslipRepository.findByStatus(Payslip.PayslipStatus.ISSUED).size();
    }

    @Transactional
    public String createPayslip(Employee employee, Department department, BigDecimal basicSalary, BigDecimal deductions) {
        if (employee == null || department == null) {
            return "Employee and Department are required.";
        }
        if (basicSalary == null || deductions == null) {
            return "Please provide both basic salary and deductions.";
        }
        if (basicSalary.compareTo(BigDecimal.ZERO) < 0 || deductions.compareTo(BigDecimal.ZERO) < 0) {
            return "Salary and deductions must be positive values.";
        }

        BigDecimal netSalary = basicSalary.subtract(deductions).setScale(2, RoundingMode.HALF_UP);
        if (netSalary.compareTo(BigDecimal.ZERO) < 0) {
            return "Deductions cannot exceed the basic salary.";
        }

        Payslip payslip = new Payslip();
        payslip.setEmployee(employee);
        payslip.setDepartment(department);
        payslip.setIssueDate(LocalDate.now());
        payslip.setBasicSalary(basicSalary.setScale(2, RoundingMode.HALF_UP));
        payslip.setDeductions(deductions.setScale(2, RoundingMode.HALF_UP));
        payslip.setNetSalary(netSalary);
        payslip.setStatus(Payslip.PayslipStatus.ISSUED);
        payslipRepository.save(payslip);

        return null;
    }

    @Transactional
    public void markPaid(Long payslipId) {
        Optional<Payslip> optionalPayslip = payslipRepository.findById(payslipId);
        optionalPayslip.ifPresent(payslip -> {
            payslip.setStatus(Payslip.PayslipStatus.PAID);
            payslip.setPayDate(LocalDate.now());
            payslipRepository.save(payslip);
        });
    }
}

