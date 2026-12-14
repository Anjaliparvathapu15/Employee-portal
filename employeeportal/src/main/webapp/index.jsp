<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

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
            linear-gradient(rgba(5, 35, 75, 0.35),
                            rgba(5, 35, 75, 0.45)),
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

    /* Main section */
    .main-container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px;
    }

    .welcome-card {
        width: 90%;
        max-width: 850px;
        padding: 55px 35px;
        text-align: center;
        background: rgba(255, 255, 255, 0.91);
        border-radius: 20px;
        box-shadow: 0 10px 35px rgba(0,0,0,0.25);
        backdrop-filter: blur(5px);
    }

    .welcome-card h1 {
        color: #064583;
        font-size: 38px;
        margin-bottom: 18px;
    }

    .welcome-card p {
        color: #505b6b;
        font-size: 18px;
        margin-bottom: 35px;
    }

    .buttons {
        display: flex;
        justify-content: center;
        gap: 25px;
        flex-wrap: wrap;
    }

    .btn {
        display: inline-block;
        padding: 16px 30px;
        text-decoration: none;
        color: white;
        font-size: 17px;
        font-weight: bold;
        border-radius: 10px;
        transition: 0.3s;
    }

    .add-btn {
        background: linear-gradient(90deg, #20ad65, #079c91);
    }

    .view-btn {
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

    @media(max-width: 600px) {
        header {
            padding: 18px;
            font-size: 23px;
        }

        .welcome-card {
            padding: 35px 20px;
        }

        .welcome-card h1 {
            font-size: 28px;
        }

        .buttons {
            flex-direction: column;
        }

        .btn {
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

        <div class="welcome-card">

            <h1>Employee Management System</h1>

            <p>
                Manage employee records easily and efficiently.
                Welcome to our Employee Management Portal!
            </p>

            <div class="buttons">

                <a href="${pageContext.request.contextPath}/employeeform"
                   class="btn add-btn">
                    + Add Employee
                </a>

                <a href="${pageContext.request.contextPath}/view"
                   class="btn view-btn">
                    View Employees
                </a>

            </div>

        </div>

    </div>

    <footer>
        &copy; 2026 Employee Management System. All Rights Reserved.
    </footer>

</body>
</html>