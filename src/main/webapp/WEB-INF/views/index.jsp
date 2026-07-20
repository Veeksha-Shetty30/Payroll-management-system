<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payroll Management System</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-currency-dollar"></i> Payroll PMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white" href="/departments">Departments</a>
            <a class="nav-link text-white" href="/employees">Employees</a>
            <a class="nav-link text-white" href="/payslips">Payslips</a>

        </div>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Payroll Dashboard</h2>
    <div class="row g-3">
        <div class="col-md-4">
            <div class="card text-white bg-primary">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Total Departments</h6>
                        <h2 class="mb-0">${totalDepartments}</h2>
                    </div>
                    <i class="bi bi-building fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/departments" class="text-white text-decoration-none">View departments &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-success">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Active Departments</h6>
                        <h2 class="mb-0">${activeDepartments}</h2>
                    </div>
                    <i class="bi bi-check-circle fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/departments" class="text-white text-decoration-none">Manage departments &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-info">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Employees</h6>
                        <h2 class="mb-0">${totalEmployees}</h2>
                    </div>
                    <i class="bi bi-people fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/employees" class="text-white text-decoration-none">Manage employees &rarr;</a></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card text-white bg-secondary">
                <div class="card-body d-flex justify-content-between align-items-center">
                    <div>
                        <h6 class="card-title">Issued Payslips</h6>
                        <h2 class="mb-0">${issuedPayslips}</h2>
                    </div>
                    <i class="bi bi-file-earmark-text fs-1 opacity-50"></i>
                </div>
                <div class="card-footer"><a href="/payslips" class="text-white text-decoration-none">View payslips &rarr;</a></div>
            </div>
        </div>

    </div>

    <div class="row mt-4">
        <div class="col">
            <h5>Quick Actions</h5>
            <a href="/departments/add" class="btn btn-outline-primary me-2">Add Department</a>
            <a href="/employees/add" class="btn btn-outline-info me-2">Add Employee</a>
            <a href="/payslips/add" class="btn btn-outline-success me-2">Generate Payslip</a>

        </div>
    </div>
</div>
</body>
</html>
