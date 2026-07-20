package com.payroll.service;

import com.payroll.model.Department;
import com.payroll.model.Payslip;
import com.payroll.repository.DepartmentRepository;
import com.payroll.repository.PayslipRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class DepartmentService {

    private final DepartmentRepository departmentRepository;
    private final PayslipRepository payslipRepository;

    public DepartmentService(DepartmentRepository departmentRepository, PayslipRepository payslipRepository) {
        this.departmentRepository = departmentRepository;
        this.payslipRepository = payslipRepository;
    }

    public List<Department> getAllDepartments() {
        return departmentRepository.findAll();
    }

    public Optional<Department> getDepartmentById(Long id) {
        return departmentRepository.findById(id);
    }

    public Department saveDepartment(Department department) {
        return departmentRepository.save(department);
    }

    public void deleteDepartment(Long id) {
        departmentRepository.deleteById(id);
    }

    public List<Department> getActiveDepartments() {
        return departmentRepository.findByStatus(Department.DepartmentStatus.ACTIVE);
    }

    public long countByStatus(Department.DepartmentStatus status) {
        return departmentRepository.findByStatus(status).size();
    }

    public long countAll() {
        return departmentRepository.count();
    }

    public long getPayslipCount(Department department) {
        return payslipRepository.countByDepartmentAndStatus(department, Payslip.PayslipStatus.ISSUED);
    }
}

