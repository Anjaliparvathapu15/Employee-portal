<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Registration</title>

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
        linear-gradient(rgba(5, 35, 75, 0.45),
                        rgba(5, 35, 75, 0.55)),
        url("${pageContext.request.contextPath}/resources/images/employees-bg.png");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;

    display: flex;
    flex-direction: column;
}

/* Header */

header {
    background: linear-gradient(90deg, #063b78, #0878bd);
    color: white;
    padding: 22px 55px;
    font-size: 28px;
    font-weight: bold;
    letter-spacing: 1px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.2);
}

/* Main Container */

.main-container {
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 35px 20px;
}

/* Registration Card */

.form-card {
    width: 90%;
    max-width: 700px;
    padding: 35px 45px;

    background: rgba(255, 255, 255, 0.93);
    border-radius: 20px;

    box-shadow: 0 10px 35px rgba(0,0,0,0.25);
    backdrop-filter: blur(5px);
}

.form-card h2 {
    text-align: center;
    color: #064583;
    font-size: 32px;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: #505b6b;
    font-size: 15px;
    margin-bottom: 28px;
}

/* Form Layout */

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px 22px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.form-group label {
    color: #173b61;
    font-weight: 600;
    margin-bottom: 8px;
    font-size: 15px;
}

.form-group input {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 15px;
    outline: none;
    background: white;
    transition: 0.3s;
}

.form-group input:focus {
    border-color: #0878bd;
    box-shadow: 0 0 7px rgba(8,120,189,0.25);
}

/* Buttons */

.button-group {
    display: flex;
    justify-content: center;
    gap: 20px;
    margin-top: 30px;
}

.btn {
    display: inline-block;
    padding: 14px 28px;
    text-decoration: none;
    color: white;
    font-size: 16px;
    font-weight: bold;
    border: none;
    border-radius: 9px;
    cursor: pointer;
    transition: 0.3s;
}

.submit-btn {
    background: linear-gradient(90deg, #20ad65, #079c91);
}

.back-btn {
    background: linear-gradient(90deg, #0878df, #0755ad);
}

.btn:hover {
    transform: translateY(-4px);
    box-shadow: 0 7px 15px rgba(0,0,0,0.2);
}

/* Footer */

footer {
    background: #063b78;
    color: white;
    text-align: center;
    padding: 17px;
    font-size: 14px;
}

/* Responsive */

@media(max-width: 600px) {

    header {
        padding: 18px;
        font-size: 23px;
    }

    .form-card {
        padding: 30px 22px;
    }

    .form-card h2 {
        font-size: 26px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .button-group {
        flex-direction: column;
    }

    .btn {
        text-align: center;
        width: 100%;
    }
}

</style>
</head>

<body>

    <header>
        Employee Portal
    </header>

    <div class="main-container">

        <div class="form-card">

            <h2>Employee Registration</h2>

            <p class="subtitle">
                Enter employee details to register a new employee.
            </p>

            <form:form
                action="${pageContext.request.contextPath}/saveEmployee"
                method="post"
                modelAttribute="employee">

                <div class="form-grid">

                    <div class="form-group">
                        <label>Employee ID</label>
                        <form:input path="eid" type="number" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee Name</label>
                        <form:input path="name" placeholder="Enter employee name"
                                    required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee Age</label>
                        <form:input path="age" type="number"
                                    placeholder="Enter age" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee Salary</label>
                        <form:input path="salary" type="number" step="any"
                                    placeholder="Enter salary" required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee Phone</label>
                        <form:input path="phone" type="tel"
                                    placeholder="Enter phone number"
                                    required="true"/>
                    </div>

                    <div class="form-group">
                        <label>Employee City</label>
                        <form:input path="city" placeholder="Enter city"
                                    required="true"/>
                    </div>

                </div>

                <div class="button-group">

                    <button type="submit" class="btn submit-btn">
                        Register Employee
                    </button>

                    <a href="${pageContext.request.contextPath}/"
                       class="btn back-btn">
                        Back to Home
                    </a>

                </div>

            </form:form>

        </div>

    </div>

    <footer>
        &copy; 2026 Employee Management System. All Rights Reserved.
    </footer>

</body>
</html>