<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Department Form - Payroll PMS</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="/"><i class="bi bi-currency-dollar"></i> Payroll PMS</a>
        <div class="navbar-nav ms-3">
            <a class="nav-link text-white active" href="/departments">Departments</a>
            <a class="nav-link text-white" href="/employees">Employees</a>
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
                        <c:when test="${department.id != null}">Edit Department</c:when>
                        <c:otherwise>Add New Department</c:otherwise>
                    </c:choose>
                </div>
                <div class="card-body">
                    <c:set var="action" value="${department.id != null ? '/departments/edit/'.concat(department.id) : '/departments/add'}"/>
                    <form action="${action}" method="post">
                        <div class="mb-3">
                            <label class="form-label">Department Code</label>
                            <input type="text" name="code" class="form-control" value="${department.code}" required placeholder="e.g. HR">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Department Name</label>
                            <input type="text" name="name" class="form-control" value="${department.name}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" class="form-control" value="${department.location}">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select">
                                <c:forEach var="s" items="${statuses}">
                                    <option value="${s}" ${department.status == s ? 'selected' : ''}>${s}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Save</button>
                            <a href="/departments" class="btn btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
