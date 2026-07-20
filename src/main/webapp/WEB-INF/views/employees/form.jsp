<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Form - Payroll PMS</title>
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
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <c:choose>
                        <c:when test="${employee.id != null}">Edit Employee</c:when>
                        <c:otherwise>Add New Employee</c:otherwise>
                    </c:choose>
                </div>
                <div class="card-body">
                    <c:set var="action" value="${employee.id != null ? '/employees/edit/'.concat(employee.id) : '/employees/add'}"/>
                    <form action="${action}" method="post">
                        <div class="mb-3">
                            <label class="form-label">Employee ID</label>
                            <input type="text" name="employeeId" class="form-control" value="${employee.employeeId}" required placeholder="e.g. EMP001">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Full Name</label>
                            <input type="text" name="name" class="form-control" value="${employee.name}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control" value="${employee.email}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Phone</label>
                            <input type="text" name="phone" class="form-control" value="${employee.phone}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Gender</label>
                            <select name="gender" class="form-select">
                                <option value="">-- Select --</option>
                                <c:forEach var="g" items="${genders}">
                                    <option value="${g}" ${employee.gender == g ? 'selected' : ''}>${g}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Save</button>
                            <a href="/employees" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
