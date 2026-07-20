package com.payroll;

import com.payroll.model.Department;
import com.payroll.model.Employee;
import com.payroll.repository.DepartmentRepository;
import com.payroll.repository.EmployeeRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataLoader implements CommandLineRunner {

    private final DepartmentRepository departmentRepository;
    private final EmployeeRepository employeeRepository;

    public DataLoader(DepartmentRepository departmentRepository, EmployeeRepository employeeRepository) {
        this.departmentRepository = departmentRepository;
        this.employeeRepository = employeeRepository;
    }

    @Override
    public void run(String... args) {
        addDepartment("HR", "Human Resources", "Building A", Department.DepartmentStatus.ACTIVE);
        addDepartment("FIN", "Finance", "Building B", Department.DepartmentStatus.ACTIVE);
        addDepartment("ENG", "Engineering", "Building C", Department.DepartmentStatus.ACTIVE);

        addEmployee("EMP001", "Alice Johnson", "alice@example.com", "9876543210", Employee.Gender.FEMALE);
        addEmployee("EMP002", "Bob Smith", "bob@example.com", "9876543211", Employee.Gender.MALE);
        addEmployee("EMP003", "Carol White", "carol@example.com", "9876543212", Employee.Gender.FEMALE);
        addEmployee("EMP004", "David Brown", "david@example.com", "9876543213", Employee.Gender.MALE);
    }

    private void addDepartment(String code, String name, String location, Department.DepartmentStatus status) {
        Department department = new Department();
        department.setCode(code);
        department.setName(name);
        department.setLocation(location);
        department.setStatus(status);
        departmentRepository.save(department);
    }

    private void addEmployee(String employeeId, String name, String email, String phone, Employee.Gender gender) {
        Employee employee = new Employee();
        employee.setEmployeeId(employeeId);
        employee.setName(name);
        employee.setEmail(email);
        employee.setPhone(phone);
        employee.setGender(gender);
        employeeRepository.save(employee);
    }
}

