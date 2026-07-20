package com.payroll.repository;

import com.payroll.model.Department;
import com.payroll.model.Payslip;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PayslipRepository extends JpaRepository<Payslip, Long> {
    List<Payslip> findByStatus(Payslip.PayslipStatus status);
    long countByDepartmentAndStatus(Department department, Payslip.PayslipStatus status);
}

