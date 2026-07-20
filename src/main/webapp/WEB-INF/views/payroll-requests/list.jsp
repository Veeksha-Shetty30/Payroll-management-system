<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Payroll Requests - Payroll PMS</title>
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
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Payroll Requests</h2>
        <a href="/payroll-requests/add" class="btn btn-primary"><i class="bi bi-plus-lg"></i> New Request</a>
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
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Request Type</th>
            <th>Reason</th>
            <th>Date</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="r" items="${requests}" varStatus="vs">
            <tr>
                <td>${vs.count}</td>
                <td>${r.employeeName}</td>
                <td>${r.employeeEmail}</td>
                <td>${r.employeePhone}</td>
                <td>${r.requestType}</td>
                <td>${r.reason}</td>
                <td>${r.requestDate}</td>
                <td>
                    <c:choose>
                        <c:when test="${r.status == 'PENDING'}">
                            <span class="badge bg-warning text-dark">PENDING</span>
                        </c:when>
                        <c:when test="${r.status == 'APPROVED'}">
                            <span class="badge bg-success">APPROVED</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge bg-danger">REJECTED</span>
                        </c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${r.status == 'PENDING'}">
                        <a href="/payroll-requests/approve/${r.id}" class="btn btn-sm btn-success">Approve</a>
                        <a href="/payroll-requests/reject/${r.id}" class="btn btn-sm btn-danger">Reject</a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
        <c:if test="${empty requests}">
            <tr><td colspan="9" class="text-center text-muted">No requests submitted yet.</td></tr>
        </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
