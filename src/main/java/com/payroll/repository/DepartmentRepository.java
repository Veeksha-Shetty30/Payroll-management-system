package com.payroll.repository;

import com.payroll.model.Department;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface DepartmentRepository extends JpaRepository<Department, Long> {
    List<Department> findByStatus(Department.DepartmentStatus status);
}

