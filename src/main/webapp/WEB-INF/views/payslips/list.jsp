<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payslips - Payroll PMS</title>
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
            <a class="nav-link text-white active" href="/payslips">Payslips</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Payslips</h2>
        <a href="/payslips/add" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Generate Payslip</a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Employee</th>
            <th>Employee ID</th>
            <th>Department</th>
            <th>Basic Salary</th>
            <th>Deductions</th>
            <th>Net Salary</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${payslips}" varStatus="vs">
            <tr>
                <td>${vs.count}</td>
                <td>${p.employee.name}</td>
                <td>${p.employee.employeeId}</td>
                <td>${p.department.name}</td>
                <td>${p.basicSalary}</td>
                <td>${p.deductions}</td>
                <td>${p.netSalary}</td>
                <td>
                    <c:choose>
                        <c:when test="${p.status == 'ISSUED'}">
                            <span class="badge bg-warning text-dark">ISSUED</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-success">PAID</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${p.status == 'ISSUED'}">
                        <a href="/payslips/pay/${p.id}" class="btn btn-sm btn-outline-success" onclick="return confirm('Mark payslip for ${p.employee.name} as paid?')">Mark Paid</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty payslips}">
            <tr><td colspan="9" class="text-center text-muted">No payslips found.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
