<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.daoimpl.RestaurantDAOImpl, com.tap.model.Restaurant, java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Explore Restaurants | Online Food Delivery</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #fafafa;
        margin: 0;
        padding: 0;
    }

    header {
        background-color: #ff6f00;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    }

    .logo {
        font-size: 26px;
        font-weight: bold;
        letter-spacing: 1px;
    }

    .nav-links {
        display: flex;
        gap: 20px;
    }

    .nav-links a {
        color: white;
        text-decoration: none;
        font-weight: 500;
        font-size: 16px;
        padding: 8px 15px;
        border-radius: 8px;
        transition: background 0.3s ease;
    }

    .nav-links a:hover {
        background-color: rgba(255, 255, 255, 0.2);
    }

    .container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
        gap: 25px;
        padding: 30px;
        max-width: 1200px;
        margin: 0 auto;
    }

    .restaurant-card {
        background: #fff;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
        text-decoration: none;
        color: #333;
    }

    .restaurant-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 8px 18px rgba(0, 0, 0, 0.2);
    }

    .restaurant-image {
        width: 100%;
        height: 180px;
        object-fit: cover;
    }

    .restaurant-details {
        padding: 15px;
    }

    .restaurant-name {
        font-size: 20px;
        font-weight: 600;
        color: #ff6f00;
        margin-bottom: 5px;
    }

    .restaurant-location {
        color: #777;
        font-size: 14px;
        margin-bottom: 6px;
    }

    .restaurant-cuisine-type {
        display: inline-block;
        background-color: #fff3e0;
        color: #ff6f00;
        padding: 4px 10px;
        border-radius: 10px;
        font-size: 13px;
        margin-bottom: 5px;
    }

    .restaurant-delivery-time {
        font-size: 14px;
        color: #00796b;
    }

    footer {
        text-align: center;
        padding: 15px;
        background-color: #333;
        color: #fff;
        font-size: 14px;
        margin-top: 30px;
    }

    a {
        text-decoration: none;
        color: inherit;
    }

    @media (max-width: 700px) {
        header {
            flex-direction: column;
            align-items: flex-start;
        }
        .nav-links {
            flex-wrap: wrap;
            margin-top: 10px;
        }
    }
</style>
</head>
<body>

<header>
    <div class="logo">🍴 Explore Restaurants</div>
    <div class="nav-links">
        <a href=".jsp">Home</a>
        <a href="about.jsp">About Us</a>
        <a href="contact.jsp">Contact</a>
        <a href="login1.jsp">Login</a>
        <a href="Register.jsp">Signup</a>
    </div>
</header>

<div class="container">
    <%
        List<Restaurant> restaurant = (List<Restaurant>) request.getAttribute("AllRestaurants");
        if (restaurant != null && !restaurant.isEmpty()) {
            for (Restaurant res : restaurant) {
    %>
    <a href="menu?restaurantId=<%=res.getRestaurantId()%>">
        <div class="restaurant-card">
            <img alt="Restaurant Image" src="<%=res.getImagePath()%>" class="restaurant-image">
            <div class="restaurant-details">
                <div class="restaurant-name"><%=res.getName()%></div>
                <div class="restaurant-location"><%=res.getAddress()%></div>
                <div class="restaurant-cuisine-type"><%=res.getCusineType()%></div>
                <div class="restaurant-delivery-time">⏱ ETA: <%=res.getEta()%></div>
            </div>
        </div>
    </a>
    <%
            }
        } else {
    %>
    <p style="text-align:center; color:#777; font-size:1.1rem;">No restaurants available right now 🍽</p>
    <%
        }
    %>
</div>

<footer>© 2025 Online Food Delivery App | All Rights Reserved</footer>

</body>
</html>
