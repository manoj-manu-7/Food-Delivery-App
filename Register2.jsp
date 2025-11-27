<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration | Food Delivery App</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #ff7e5f, #feb47b);
        margin: 0;
        padding: 40px 0;
        min-height: 100vh;
        display: flex;
        align-items: flex-start;
        justify-content: center;
        overflow-y: auto;
    }

    .register-container {
        background-color: #ffffff;
        border-radius: 20px;
        box-shadow: 0px 4px 20px rgba(0, 0, 0, 0.2);
        width: 450px;
        max-width: 90%;
        padding: 2rem 2.5rem;
        margin-bottom: 40px;
        animation: fadeIn 0.5s ease-in-out;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-10px);}
        to {opacity: 1; transform: translateY(0);}
    }

    .register-container h2 {
        text-align: center;
        color: #ff7e5f;
        margin-bottom: 1rem;
        font-weight: 600;
    }

    .btn-primary {
        background-color: #ff7e5f;
        border: none;
        border-radius: 10px;
    }

    .btn-primary:hover {
        background-color: #feb47b;
    }

    .form-select, .form-control {
        border-radius: 10px;
    }

    .text-center a {
        color: #ff7e5f;
        text-decoration: none;
    }

    .text-center a:hover {
        text-decoration: underline;
    }

    @media (max-width: 600px) {
        body {
            padding: 20px 10px;
        }
        .register-container {
            width: 100%;
            padding: 1.5rem;
        }
        .register-container h2 {
            font-size: 1.4rem;
        }
    }
</style>
</head>
<body>

<div class="register-container">
    <h2>Register Account</h2>

    <% 
        String error = request.getParameter("error");
        if ("1".equals(error)) {
    %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            Registration failed! Please try again.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } %>

    <form action="RegisterServlet" method="post">
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" class="form-control" name="name" required placeholder="Enter your full name">
        </div>

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" class="form-control" name="username" required placeholder="Choose a username">
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" class="form-control" name="password" required placeholder="Enter password">
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" class="form-control" name="email" required placeholder="Enter your email">
        </div>

        <div class="mb-3">
            <label class="form-label">Phone</label>
            <input type="text" class="form-control" name="phone" required placeholder="Enter phone number">
        </div>

        <div class="mb-3">
            <label class="form-label">Address</label>
            <textarea class="form-control" name="address" rows="2" required placeholder="Enter your address"></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Role</label>
            <select class="form-select" name="role" required>
                <option value="" disabled selected>Select role</option>
                <option value="customer">Customer</option>
                <option value="restaurant_admin">Restaurant Admin</option>
                <option value="super_admin">Super Admin</option>
            </select>
        </div>

        <button type="submit" class="btn btn-primary w-100">Register</button>

        <div class="mt-3 text-center">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
