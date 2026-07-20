<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employees - Payroll PMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-currency-dollar"></i> Payroll PMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white" href="/departments">Departments</a>
            <a class="nav-link text-white active" href="/employees">Employees</a>
            <a class="nav-link text-white" href="/payslips">Payslips</a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Employees</h2>
        <a href="/employees/add" class="btn btn-primary"><i class="bi bi-plus-lg"></i> Add Employee</a>
    </div>

    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show">${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>#</th>
            <th>Employee ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Gender</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="e" items="${employees}" varStatus="vs">
            <tr>
                <td>${vs.count}</td>
                <td><strong>${e.employeeId}</strong></td>
                <td>${e.name}</td>
                <td>${e.email}</td>
                <td>${e.phone}</td>
                <td>${e.gender}</td>
                <td>
                    <a href="/employees/edit/${e.id}" class="btn btn-sm btn-outline-secondary">Edit</a>
                    <a href="/employees/delete/${e.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Remove employee ${e.name}?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty employees}">
            <tr><td colspan="7" class="text-center text-muted">No employees found.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
