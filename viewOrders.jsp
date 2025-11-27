<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.tap.model.*,com.tap.daoimpl.*, java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<title>My Orders | Online Food Delivery</title>
<style>
html, body {
    height: 100%;
    margin: 0;
    display: flex;
    flex-direction: column;
    font-family: 'Poppins', sans-serif;
    background-color: #fafafa;
}

/* ---------- Header ---------- */
header {
    background-color: #ff6f00;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 40px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    position: sticky;
    top: 0;
    z-index: 100;
}

.logo {
    font-size: 26px;
    font-weight: bold;
    letter-spacing: 1px;
}

.nav-links {
    display: flex;
    align-items: center;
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
/* ---------- Footer Button Style (matches header nav) ---------- */
.footer-link-btn {
  background: none;
  border: none;
  color: white;
  font-weight: 500;
  font-size: 16px;
  cursor: pointer;
  padding: 6px 14px;
  border-radius: 8px;
  transition: background 0.3s ease, transform 0.2s ease;
  text-decoration: none;
}

/* Hover effect – same as links */
.footer-link-btn:hover {
  background-color: rgba(255, 255, 255, 0.2);
  transform: translateY(-1px);
}

/* Click animation */
.footer-link-btn:active {
  transform: scale(0.97);
}

/* Keep both forms inline and centered if inside footer */
footer form {
  display: inline;
  margin: 0 8px;
}


/* ---------- User Menu ---------- */
.user-menu {
    position: relative;
    display: inline-block;
}

.user-btn {
    background-color: white;
    color: #ff6f00;
    border: none;
    border-radius: 20px;
    padding: 8px 15px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.user-btn:hover {
    background-color: #fff3e0;
}

.dropdown-content {
    display: none;
    position: absolute;
    right: 0;
    background-color: #fff;
    min-width: 160px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    border-radius: 8px;
    z-index: 1;
}

.dropdown-btn {
    background: none;
    border: none;
    color: #333;
    padding: 10px 15px;
    width: 100%;
    text-align: left;
    font-size: 15px;
    cursor: pointer;
    font-family: 'Poppins', sans-serif;
}

.dropdown-btn:hover {
    background-color: #ffe0b2;
}

.user-menu:hover .dropdown-content {
    display: block;
}

/* ---------- Orders Section ---------- */
.orders-container {
    max-width: 900px;
    margin: 40px auto;
    padding: 0 20px;
}

.order-card {
    background: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    margin-bottom: 25px;
    padding: 20px;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.order-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
}

.order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 15px;
}

.restaurant-name {
    font-weight: 600;
    font-size: 18px;
    color: #222;
}

.order-status {
    font-size: 14px;
    font-weight: bold;
    text-transform: uppercase;
    border-radius: 6px;
    padding: 5px 10px;
}

.status-delivered {
    background-color: #d4edda;
    color: #155724;
}

.status-pending {
    background-color: #fff3cd;
    color: #856404;
}

.status-cancelled {
    background-color: #f8d7da;
    color: #721c24;
}

.order-items {
    margin-bottom: 10px;
}

.order-item {
    display: flex;
    justify-content: space-between;
    margin-bottom: 5px;
    color: #444;
}

.order-total {
    text-align: right;
    font-weight: 600;
    font-size: 16px;
    color: #ff6f00;
}

/* ---------- Footer Section ---------- */

/* ---------- Footer Section ---------- */
footer {
    background-color: #333;
    color: #fff;
    padding: 40px 30px 20px;
    margin-top: 50px;
}

.footer-content {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 30px;
    margin-bottom: 30px;
}

.footer-section h3 {
    color: #ff6f00;
    font-size: 18px;
    margin-bottom: 15px;
    font-weight: 600;
}

.footer-section p,
.footer-section ul {
    color: #ccc;
    font-size: 14px;
    line-height: 1.8;
}

.footer-section ul {
    list-style: none;
    padding: 0;
    margin: 0;
    text-align: left;
}

/* Fix alignment for Home, Cart, My Orders buttons */
.footer-section ul li {
    margin-bottom: 10px;
    display: flex;
    align-items: center;
    justify-content: flex-start;
}

/* Forms inside footer behave like normal links */
.footer-section ul li form {
    display: inline-block;
    margin: 0;
    padding: 0;
}

/* Uniform link + button style */
.footer-link {
    background: none;
    border: none;
    color: #ccc;
    font-size: 14px;
    font-family: 'Poppins', sans-serif;
    cursor: pointer;
    padding: 0;
    margin: 0;
    text-decoration: none;
    width: auto;
    text-align: left;
    transition: color 0.3s ease;
}

/* Hover color same for both <a> and <button> links */
.footer-link:hover,
.footer-section ul li a.footer-link:hover {
    color: #ff6f00;
}

/* Social icons */
.social-links {
    display: flex;
    gap: 15px;
    margin-top: 15px;
}

.social-links a {
    display: inline-block;
    width: 40px;
    height: 40px;
    background-color: #ff6f00;
    color: white;
    border-radius: 50%;
    text-align: center;
    line-height: 40px;
    font-size: 18px;
    text-decoration: none;
    transition: transform 0.3s ease, background-color 0.3s ease;
}

.social-links a:hover {
    transform: scale(1.1);
    background-color: #e65100;
}

/* Contact info spacing */
.contact-info p {
    margin: 8px 0;
    display: flex;
    align-items: center;
    gap: 10px;
}

/* Footer bottom copyright */
.footer-bottom {
    text-align: center;
    padding-top: 20px;
    border-top: 1px solid #555;
    color: #aaa;
    font-size: 13px;
}

@media (max-width: 700px) {
    .footer-content {
        grid-template-columns: 1fr;
    }
}

</style>
</head>

<body>

<header>
    <div class="logo">🍽️ My Orders</div>
    <div class="nav-links">
        <form action="homeServlet" method="post" style="display:inline;">
  <button type="submit" class="footer-link-btn">Home</button>
</form>

        <a href="#about">About Us</a>
        <a href="#contact">Contact</a>

        <form action="cart.jsp" method="post" style="display:inline;">
  <button type="submit" class="footer-link-btn">🛒 Cart</button>
</form>

        <% String username = (String) session.getAttribute("name");
           if (username != null) { %>
        <div class="user-menu">
            <button class="user-btn">👤 <%= username %> ⬇</button>
            <div class="dropdown-content">
                <form action="profile" method="post" style="margin:0;">
                    <button type="submit" class="dropdown-btn">Profile</button>
                </form>
                <form action="viewOrders" method="post" style="margin:0;">
                    <button type="submit" class="dropdown-btn">My Orders</button>
                </form>
                <form action="logout" method="post" style="margin:0;">
                    <button type="submit" class="dropdown-btn">Logout</button>
                </form>
            </div>
        </div>
        <% } else { %>
        <a href="login2.jsp">Login</a>
        <a href="Register.jsp">Signup</a>
        <% } %>
    </div>
</header>

<div class="orders-container">
    <%
        MenuDAOImpl menu = new MenuDAOImpl();
        OrderItemDAOImpl orderitem = new OrderItemDAOImpl();
        RestaurantDAOImpl restaurant = new RestaurantDAOImpl();
        List<Order> orderList = (List<Order>) request.getAttribute("orderss");

        if (orderList != null && !orderList.isEmpty()) {
            for (int i = orderList.size() - 1; i >= 0; i--) {
                Order orders = orderList.get(i);
                Restaurant rest = restaurant.getRestaurant(orders.getRestaurantId());
                List<OrderItem> orderItems = orderitem.getAllOrderItemByOrderId(orders.getOrderId());
    %>
    <div class="order-card">
        <div class="order-header">
            <div>
                <div class="restaurant-name"><%= rest.getName() %></div>
                <small>Order #<%= orders.getOrderId() %> | <%= orders.getOrderDate() %></small>
            </div>
            <div class="order-status 
                <%= orders.getStatus().equalsIgnoreCase("Delivered") ? "status-delivered" : 
                    orders.getStatus().equalsIgnoreCase("Pending") ? "status-pending" : 
                    "status-cancelled" %>">
                <%= orders.getStatus() %>
            </div>
        </div>

        <div class="order-items">
            <% for (OrderItem ords : orderItems) {
                   Menu m = menu.getMenu(ords.getItemId()); %>
            <div class="order-item">
                <span><%= m.getItemName() %> × <%= ords.getQuantity() %></span>
                <span>₹<%= ords.getTotalPrice() * ords.getQuantity() %></span>
            </div>
            <% } %>
        </div>

        <div class="order-total">Total: ₹<%= orders.getTotalAmount() %></div>
    </div>
    <% } } else { %>
    <p style="text-align:center; color:#777; font-size:18px;">You have no orders yet.</p>
    <% } %>
</div>

<footer id="about">
    <div class="footer-content">
        <!-- About Section -->
        <div class="footer-section">
            <h3>About Us</h3>
            <p>
                We deliver delicious food from your favorite restaurants right to your doorstep. 
                Fast, fresh, and affordable - that's our promise!
            </p>
        </div>

        <!-- Quick Links -->
        <div class="footer-section">
            <h3>Quick Links</h3>
            <ul>
                <li>
                    <form action="homeServlet" method="post" style="display: inline;">
                        <button type="submit" class="footer-link">Home</button>
                    </form>
                </li>
                <li>
                    <form action="cart.jsp" method="post" style="display: inline;">
                        <button type="submit" class="footer-link">Cart</button>
                    </form>
                </li>
                <li>
                    <form action="viewOrders" method="post" style="display: inline;">
                        <button type="submit" class="footer-link">My Orders</button>
                    </form>
                </li>
                <li><a href="#" class="footer-link">Privacy Policy</a></li>
                <li><a href="#" class="footer-link">Terms & Conditions</a></li>
            </ul>
        </div>

        <!-- Contact Info -->
        <div class="footer-section" id="contact">
            <h3>Contact Us</h3>
            <div class="contact-info">
                <p>📧 support@foodexpress.com</p>
                <p>📞 +91 9876543210</p>
                <p>📍 Bangalore, Karnataka, India</p>
                <p>🕒 24/7 Customer Support</p>
            </div>
        </div>

        <!-- Social Media -->
        <div class="footer-section">
            <h3>Follow Us</h3>
            <p>Stay connected with us on social media</p>
            <div class="social-links">
                <a href="https://www.linkedin.com" target="_blank" title="LinkedIn">🔗</a>
                <a href="https://www.instagram.com" target="_blank" title="Instagram">📷</a>
                <a href="https://www.facebook.com" target="_blank" title="Facebook">📘</a>
                <a href="https://www.twitter.com" target="_blank" title="Twitter">🐦</a>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        © 2025 FoodExpress | All Rights Reserved | Made with ❤️ in India
    </div>
</footer>


</body>
</html>
