<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | Online Food Delivery App</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #ff7e5f, #feb47b);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        .login-container {
            background-color: white;
            padding: 2rem 3rem;
            border-radius: 20px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
            width: 400px;
        }
        .login-container h2 {
            text-align: center;
            margin-bottom: 1.5rem;
            color: #ff7e5f;
        }
        .btn-primary {
            background-color: #ff7e5f;
            border: none;
        }
        .btn-primary:hover {
            background-color: #feb47b;
        }
        .btn-outline-secondary {
            border: 2px solid #ff7e5f;
            color: #ff7e5f;
            font-weight: 600;
        }
        .btn-outline-secondary:hover {
            background-color: #ff7e5f;
            color: white;
        }
        .btn-admin {
            background-color: #343a40;
            color: white;
            border: none;
        }
        .btn-admin:hover {
            background-color: #495057;
        }
        .error-msg {
            color: red;
            text-align: center;
        }
    </style>
</head>
<body>

    <div class="login-container">
        <h2>Food Delivery Login</h2>
        
        <!-- Display error message if available -->
        <%
            String error = request.getParameter("error");
            if (error != null) {
        %>
            <p class="error-msg">Invalid User ID or Password!</p>
        <%
            }
        %>

        <form action="login" method="post">
            <div class="mb-3">
                <label for="username" class="form-label">Email ID</label>
                <input type="text" class="form-control" id="username" name="email" required placeholder="Enter your email">
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="Enter your password">
            </div>

            <button type="submit" class="btn btn-primary w-100 mb-3">Login</button>

            <div class="mt-3 text-center">
                <p>Don't have an account? <a href="Register.jsp">Register here</a></p>
            </div>
        </form>

        <!-- Skip Login Button -->
        <form action="homeServlet" method="post">
            <button type="submit" class="btn btn-outline-secondary w-100 mb-3">Skip Login</button>
        </form>

        <!-- Admin Login Button -->
        <form action="adminLogin.jsp" method="get">
            <button type="submit" class="btn btn-admin w-100">Admin Login</button>
        </form>
    </div>

</body>
</html>
