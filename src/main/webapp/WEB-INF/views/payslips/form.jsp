<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Generate Payslip - Payroll PMS</title>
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
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">Generate Payslip</div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">${error}</div>
                    </c:if>
                    <form action="/payslips/add" method="post">
                        <div class="mb-3">
                            <label class="form-label">Employee</label>
                            <select name="employeeId" class="form-select" required>
                                <option value="">-- Select Employee --</option>
                                <c:forEach var="e" items="${employees}">
                                    <option value="${e.id}">${e.employeeId} - ${e.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Department</label>
                            <select name="departmentId" class="form-select" required>
                                <option value="">-- Select Department --</option>
                                <c:forEach var="d" items="${departments}">
                                    <option value="${d.id}">${d.code} - ${d.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Basic Salary</label>
                            <input type="number" step="0.01" name="basicSalary" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Deductions</label>
                            <input type="number" step="0.01" name="deductions" class="form-control" value="0.00" required>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Generate</button>
                            <a href="/payslips" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
