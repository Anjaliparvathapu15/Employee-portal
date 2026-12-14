<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form"
    uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    background:
        linear-gradient(rgba(10, 25, 50, 0.65),
                        rgba(10, 25, 50, 0.75)),
        url("${pageContext.request.contextPath}/resources/images/edit-employee-bg.png");

    background-size: cover;
    background-position: center;
    background-attachment: fixed;
}

/* Header */
.header {
    background: #102a43;
    color: white;
    padding: 22px;
    text-align: center;
}

.header h1 {
    font-size: 27px;
    letter-spacing: 1px;
}

.header p {
    margin-top: 5px;
    color: #cbd5e1;
}

/* Main container */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 35px 15px;
}

/* Form card */
.form-card {
    width: 100%;
    max-width: 650px;
    padding: 35px;
    background: rgba(255, 255, 255, 0.94);
    border-radius: 15px;
    box-shadow: 0 10px 35px rgba(0, 0, 0, 0.3);
}

.form-card h2 {
    text-align: center;
    color: #102a43;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 28px;
}

/* Form fields */
.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    color: #334155;
    font-weight: 600;
}

.form-group input {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    outline: none;
    font-size: 15px;
    transition: 0.3s;
}

.form-group input:focus {
    border-color: #0d9488;
    box-shadow: 0 0 5px rgba(13, 148, 136, 0.3);
}

/* Employee ID */
.full-width {
    grid-column: 1 / -1;
}

/* Buttons */
.buttons {
    display: flex;
    justify-content: center;
    gap: 15px;
    margin-top: 28px;
}

.btn {
    padding: 12px 25px;
    border: none;
    border-radius: 7px;
    color: white;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
}

.update-btn {
    background: #0d9488;
}

.update-btn:hover {
    background: #0f766e;
}

.back-btn {
    background: #2563eb;
}

.back-btn:hover {
    background: #1d4ed8;
}

/* Footer */
.footer {
    text-align: center;
    color: white;
    padding: 18px;
    background: #102a43;
    margin-top: 10px;
}

@media (max-width: 550px) {
    .form-grid {
        grid-template-columns: 1fr;
    }

    .full-width {
        grid-column: auto;
    }

    .form-card {
        padding: 25px 18px;
    }

    .buttons {
        flex-direction: column;
    }
}
</style>
</head>

<body>

    <div class="header">
        <h1>EMPLOYEE MANAGEMENT PORTAL</h1>
        <p>Update and Manage Employee Information</p>
    </div>

    <div class="container">

        <div class="form-card">

            <h2>Edit Employee Details</h2>
            <p class="subtitle">Update the employee information below</p>

            <form:form action="${pageContext.request.contextPath}/edit/update"
           method="post"
           modelAttribute="employee">

                <div class="form-grid">

                    <div class="form-group full-width">
                        <label>Employee ID</label>
                        <form:hidden path="eid"/>
                        <form:input path="eid" disabled="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee Name</label>
                        <form:input path="name" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Age</label>
                        <form:input path="age" type="number" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Salary</label>
                        <form:input path="salary" type="number"
                                    step="0.01" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Phone Number</label>
                        <form:input path="phone" type="tel" required="true"/>
                    </div>

                    <div class="form-group full-width">
                        <label>City</label>
                        <form:input path="city" required="true"/>
                    </div>

                </div>

                <div class="buttons">
                    <input type="submit" value="Update Employee"
                           class="btn update-btn"/>

                    <a href="${pageContext.request.contextPath}/view"
                       class="btn back-btn">
                        Back to Employees
                    </a>
                </div>

            </form:form>

        </div>

    </div>

    <div class="footer">
        © 2026 Employee Management Portal | All Rights Reserved
    </div>

</body>
</html>