
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employees</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    background-image:
        linear-gradient(rgba(10, 25, 50, 0.72),
                        rgba(10, 25, 50, 0.78)),
        url("${pageContext.request.contextPath}/resources/images/ListPage.png");
    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* Header */
.header {
    background: #102a43;
    color: white;
    text-align: center;
    padding: 22px;
}

.header h1 {
    font-size: 27px;
    letter-spacing: 1px;
}

.header p {
    color: #cbd5e1;
    margin-top: 5px;
}

/* Main section */
.container {
    width: 95%;
    max-width: 1250px;
    margin: 45px auto;
}

/* Table card */
.table-card {
    background: rgba(255, 255, 255, 0.96);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 10px 35px rgba(0, 0, 0, 0.3);
}

.title-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    flex-wrap: wrap;
    gap: 15px;
}

.title-section h2 {
    color: #102a43;
    font-size: 25px;
}

.subtitle {
    color: #64748b;
    margin-top: 5px;
}

/* Table */
.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

th {
    background: #102a43;
    color: white;
    padding: 15px 12px;
    text-align: center;
    font-size: 14px;
}

td {
    padding: 14px 12px;
    text-align: center;
    color: #334155;
    border-bottom: 1px solid #e2e8f0;
    font-size: 14px;
}

tbody tr:hover {
    background: #eaf6f6;
}

/* Action buttons */
.action-btn {
    display: inline-block;
    padding: 8px 15px;
    border-radius: 6px;
    text-decoration: none;
    color: white;
    font-size: 13px;
    font-weight: 600;
    transition: 0.3s;
}

.edit-btn {
    background: #2563eb;
}

.edit-btn:hover {
    background: #1d4ed8;
}

.delete-btn {
    background: #dc2626;
}

.delete-btn:hover {
    background: #b91c1c;
}

/* Bottom buttons */
.bottom-actions {
    margin-top: 25px;
    display: flex;
    justify-content: center;
    gap: 15px;
    flex-wrap: wrap;
}

.btn {
    display: inline-block;
    padding: 12px 22px;
    border-radius: 7px;
    text-decoration: none;
    color: white;
    font-weight: 600;
    transition: 0.3s;
}

.home-btn {
    background: #0d9488;
}

.home-btn:hover {
    background: #0f766e;
}

.add-btn {
    background: #2563eb;
}

.add-btn:hover {
    background: #1d4ed8;
}

/* Empty message */
.empty-message {
    text-align: center;
    padding: 30px;
    color: #64748b;
    font-size: 17px;
}

/* Footer */
.footer {
    background: #102a43;
    color: white;
    text-align: center;
    padding: 18px;
    margin-top: 40px;
}

@media (max-width: 600px) {
    .table-card {
        padding: 18px;
    }

    .title-section {
        flex-direction: column;
        align-items: flex-start;
    }
}
</style>
</head>

<body>

    <div class="header">
        <h1>EMPLOYEE MANAGEMENT PORTAL</h1>
        <p>View and Manage Employee Information</p>
    </div>

    <div class="container">

        <div class="table-card">

            <div class="title-section">
                <div>
                    <h2>Employee Details</h2>
                    <p class="subtitle">
                        Manage your employee records in one place
                    </p>
                </div>
            </div>

            <div class="table-wrapper">

                <table>
                    <thead>
                        <tr>
                            <th>Employee ID</th>
                            <th>Name</th>
                            <th>Age</th>
                            <th>Salary</th>
                            <th>Phone</th>
                            <th>City</th>
                            <th>Edit</th>
                            <th>Delete</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:choose>
                            <c:when test="${not empty employees}">

                                <c:forEach var="emp" items="${employees}">
                                    <tr>
                                        <td>${emp.eid}</td>
                                        <td>${emp.name}</td>
                                        <td>${emp.age}</td>
                                        <td>${emp.salary}</td>
                                        <td>${emp.phone}</td>
                                        <td>${emp.city}</td>

                                        <td>
                                            <a class="action-btn edit-btn"
                                               href="${pageContext.request.contextPath}/edit/${emp.eid}">
                                                Edit
                                            </a>
                                        </td>

                                        <td>
                                            <a class="action-btn delete-btn"
                                               href="${pageContext.request.contextPath}/delete/${emp.eid}"
                                               onclick="return confirm('Are you sure you want to delete this employee?')">
                                                Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>

                            </c:when>

                            <c:otherwise>
                                <tr>
                                    <td colspan="8" class="empty-message">
                                        No employee records found.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>

            </div>

            <div class="bottom-actions">

                <a href="${pageContext.request.contextPath}/"
                   class="btn home-btn">
                    Back to Home
                </a>

                <a href="${pageContext.request.contextPath}/employeeform"
                   class="btn add-btn">
                    + Add Employee
                </a>

            </div>

        </div>

    </div>

    <div class="footer">
        © 2026 Employee Management Portal | All Rights Reserved
    </div>

</body>
</html>
