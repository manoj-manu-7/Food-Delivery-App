<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.*, java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<title>My Profile | Online Food Delivery</title>
<style>
body {
	margin: 0;
	font-family: 'Poppins', sans-serif;
	background-color: #fafafa;
	color: #333;
	display: flex;
	flex-direction: column;
	min-height: 100vh;
}

/* ---------- Unified Button Link Style ---------- */
/* ---------- Navigation Button Style ---------- */
.nav-btn {
    background: none;
    border: none;
    color: white;
    font-weight: 500;
    font-size: 16px;
    cursor: pointer;
    padding: 8px 15px;
    border-radius: 8px;
    transition: background 0.3s ease;
}

/* Hover same as <a> tag */
.nav-btn:hover {
    background-color: rgba(255, 255, 255, 0.2);
}

/* Press effect */
.nav-btn:active {
    transform: scale(0.98);
}

/* Special logout color */
.logout {
    color: #ffcccc;
}
.logout:hover {
    background-color: rgba(255, 255, 255, 0.2);
}

/* Make sure forms align with links */
.nav-links form {
    display: inline;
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

/* ---------- Profile Container ---------- */
.profile-container {
	max-width: 800px;
	margin: 40px auto;
	background: #fff;
	border-radius: 16px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	padding: 30px 40px;
}

.profile-header {
	display: flex;
	align-items: center;
	gap: 25px;
	border-bottom: 1px solid #eee;
	padding-bottom: 20px;
	margin-bottom: 25px;
}

.profile-pic {
	width: 100px;
	height: 100px;
	border-radius: 50%;
	background-image:
		url('https://cdn-icons-png.flaticon.com/512/149/149071.png');
	background-size: cover;
	background-position: center;
	border: 3px solid #ff6f00;
}

.profile-header h2 {
	margin: 0;
	color: #222;
}

.profile-header p {
	color: #777;
	margin: 5px 0 0;
}

.info-section {
	margin-bottom: 20px;
}

.info-title {
	font-size: 18px;
	font-weight: 600;
	color: #ff6f00;
	margin-bottom: 10px;
	border-left: 4px solid #ff6f00;
	padding-left: 8px;
}

.info-content {
	background-color: #fff8f2;
	padding: 15px 20px;
	border-radius: 10px;
	box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.05);
}

.info-row {
	display: flex;
	justify-content: space-between;
	padding: 10px 0;
	border-bottom: 1px solid #eee;
}

.info-row:last-child {
	border-bottom: none;
}

.label {
	color: #555;
	font-weight: 500;
}

.value {
	font-weight: 600;
	color: #333;
}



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


@media ( max-width : 700px) {
	.profile-container {
		margin: 20px;
		padding: 20px;
	}
	.profile-header {
		flex-direction: column;
		text-align: center;
	}
}
</style>
</head>

<body>

	<!-- ---------- Header ---------- -->
	<header>
		<div class="logo">🍽️ Foodie Profile</div>
		<div class="nav-links">
<form action="homeServlet" method="post" style="display: inline;">
    <button type="submit" class="nav-btn">Home</button>
</form>

<a href="#about">About Us</a>
<a href="#contact">Contact</a>

<form action="viewOrders" method="post" style="margin: 0;">
    <button type="submit" class="nav-btn">My Orders</button>
</form>

<form action="cart.jsp" method="post" style="display: inline;">
    <button type="submit" class="nav-btn">🛒 Cart</button>
</form>

<form action="logout" method="post" style="margin: 0;">
    <button type="submit" class="nav-btn logout">Logout</button>
</form>

		</div>
	</header>
	<% User user=(User)session.getAttribute("user");
            List<Order> order=(List<Order>)session.getAttribute("ords");
%>
	<!-- ---------- Profile Section ---------- -->
	<div class="profile-container">
		<div class="profile-header">
			<div class="profile-pic"></div>
			<div>
				<h2><%=user.getName() %></h2>
				<p>
					Food Lover | Member since
					<%=user.getCreatedDate() %></p>
			</div>
		</div>

		<div class="info-section">
			<div class="info-title">Personal Information</div>
			<div class="info-content">
				<div class="info-row">
					<div class="label">Full Name:</div>
					<div class="value"><%=user.getName() %></div>
				</div>
				<div class="info-row">
					<div class="label">Email:</div>
					<div class="value"><%=user.getEmail() %></div>
				</div>
				<div class="info-row">
					<div class="label">Phone:</div>
					<div class="value">
						+91
						<%=user.getPhone() %></div>
				</div>
			</div>
		</div>




		<div class="info-section">
			<%
    List<Address> addressList = (List<Address>) session.getAttribute("intitalAddress");

    if (addressList != null && !addressList.isEmpty()) {
        Address initialAddress = addressList.get(0);
%>
			<div class="info-title">Address</div>
			<div class="info-content">
				<div class="info-row">
					<div class="label">Home:</div>
					<div class="value"><%= initialAddress.getAddress() %></div>
				</div>
				<div class="info-row">
					<div class="label">City:</div>
					<div class="value"><%= initialAddress.getCity() %></div>
				</div>
				<div class="info-row">
					<div class="label">Pincode:</div>
					<div class="value"><%= initialAddress.getPincode() %></div>
				</div>
			</div>
			<%
    } else {
%>
			<div class="info-title">Address</div>
			<div class="info-content">
				<p style="color: #777;">No address found. Please add one in your
					account.</p>
			</div>
			<%
    }
%>
		</div>


		<div class="info-section">
			<div class="info-title">Account Details</div>
			<div class="info-content">
				<div class="info-row">
					<div class="label">User ID:</div>
					<div class="value"><%=user.getUser_id() %></div>
				</div>
				<div class="info-row">
					<div class="label">Total Orders:</div>
					<div class="value"><%=order.size() %></div>
				</div>
				<div class="info-row">
					<%
            if (order != null && !order.isEmpty()) { 
           
            	Order ords=order.get(order.size()-1);
            %>
					<div class="label">Last Order:</div>
					<div class="value"><%=ords.getOrderDate() %></div>
					<%
             } else {%>
					<div class="label">Last Order:</div>
					<div class="value">No orders yet</div>
					<%   }
        %>

				</div>

			</div>
		</div>

		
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
