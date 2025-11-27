<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.tap.daoimpl.RestaurantDAOImpl, com.tap.model.Restaurant, java.util.List"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home | Online Food Delivery</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Poppins', sans-serif;
	background-color: #fafafa;
}

/* ----- Header Section ----- */
header {
	background-color: #ff6f00;
	color: white;
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 15px 40px;
	box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
	position: static;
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
	gap: 25px;
}

.nav-links a {
	color: white;
	text-decoration: none;
	font-weight: 500;
	font-size: 16px;
	transition: opacity 0.3s ease;
}

.nav-links a:hover {
	opacity: 0.8;
}
/* ---------- Unified Nav Button Style ---------- */
.nav-btn {
    background: none;
    border: none;
    color: white;
    font-weight: 500;
    font-size: 16px;
    cursor: pointer;
    padding: 8px 15px;
    border-radius: 8px;
    transition: background 0.3s ease, transform 0.2s ease;
    text-decoration: none; /* makes <a> look same as <button> */
}

/* Hover effect same as <a> */
.nav-btn:hover {
    background-color: rgba(255, 255, 255, 0.2);
    transform: translateY(-1px);
}

/* Press effect */
.nav-btn:active {
    transform: scale(0.97);
}

/* Ensures <form> buttons align with links */
.nav-links form {
    display: inline;
}

/* Optional: Make active link glow */
.nav-btn.active {
    background-color: rgba(255, 255, 255, 0.3);
    font-weight: 600;
}


/* ----- User Dropdown ----- */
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

.dropdown-content a {
	color: #333;
	padding: 10px 15px;
	text-decoration: none;
	display: block;
	font-size: 15px;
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

.dropdown-content a:hover {
	background-color: #ffe0b2;
}

.user-menu:hover .dropdown-content {
	display: block;
}

/* ----- Hero Banner Section ----- */
.hero-banner {
	background: linear-gradient(135deg, #ff6f00 0%, #ff8f00 100%);
	color: white;
	padding: 60px 40px;
	text-align: center;
}

.hero-banner h1 {
	font-size: 42px;
	margin-bottom: 15px;
	font-weight: 700;
}

.hero-banner p {
	font-size: 18px;
	opacity: 0.95;
}

/* ----- Offers Section ----- */
.offers-section {
	padding: 40px 30px;
	max-width: 1200px;
	margin: 0 auto;
}

.section-title {
	font-size: 28px;
	font-weight: 700;
	color: #333;
	margin-bottom: 20px;
	display: flex;
	align-items: center;
	gap: 10px;
}

.offers-container {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
	gap: 20px;
	margin-bottom: 30px;
}

.offer-card {
	background: linear-gradient(135deg, #fff3e0 0%, #ffe0b2 100%);
	border-radius: 15px;
	padding: 25px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	border: 2px solid #ff6f00;
	transition: transform 0.3s ease;
	position: relative;
	overflow: hidden;
}

.offer-card::before {
	content: '🎉';
	position: absolute;
	top: -10px;
	right: -10px;
	font-size: 60px;
	opacity: 0.2;
}

.offer-card:hover {
	transform: translateY(-5px);
}

.offer-badge {
	background-color: #ff6f00;
	color: white;
	display: inline-block;
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
	margin-bottom: 10px;
}

.offer-title {
	font-size: 20px;
	font-weight: 600;
	color: #333;
	margin-bottom: 8px;
}

.offer-description {
	font-size: 14px;
	color: #666;
	margin-bottom: 12px;
}

.offer-code {
	background-color: white;
	border: 2px dashed #ff6f00;
	padding: 8px 15px;
	border-radius: 8px;
	font-weight: 600;
	color: #ff6f00;
	display: inline-block;
	font-size: 14px;
}

/* ----- Food Categories Section ----- */
.categories-section {
	padding: 40px 30px;
	background-color: #fff;
}

.categories-container {
	max-width: 1200px;
	margin: 0 auto;
}

.categories-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
	gap: 20px;
	margin-top: 20px;
}

.category-card {
	background: white;
	border-radius: 15px;
	padding: 20px;
	text-align: center;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
	cursor: pointer;
	border: 2px solid transparent;
}

.category-card:hover {
	transform: translateY(-8px);
	border-color: #ff6f00;
	box-shadow: 0 8px 20px rgba(255, 111, 0, 0.3);
}

.category-icon {
	font-size: 50px;
	margin-bottom: 10px;
}

.category-name {
	font-size: 16px;
	font-weight: 600;
	color: #333;
}

/* ----- Best Restaurants Section ----- */
.best-restaurants-section {
	padding: 40px 30px;
	max-width: 1200px;
	margin: 0 auto;
}

.container {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
	gap: 25px;
	padding: 30px;
	max-width: 1200px;
	margin: 0 auto;
}
.container form {
    display: block;
}


.restaurant-card button {
	cursor: pointer;
}

.restaurant-card {
	background: #fff;
	border-radius: 15px;
	overflow: hidden;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
	transition: transform 0.2s ease, box-shadow 0.2s ease;
	text-decoration: none;
	color: #333;
	position: relative;
}

.restaurant-card:hover {
	transform: translateY(-6px);
	box-shadow: 0 8px 18px rgba(0, 0, 0, 0.2);
}

.restaurant-badge {
	position: absolute;
	top: 10px;
	right: 10px;
	background-color: #ff6f00;
	color: white;
	padding: 5px 10px;
	border-radius: 15px;
	font-size: 12px;
	font-weight: 600;
	z-index: 10;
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

/* ----- Footer Section ----- */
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
  <div class="logo">🍴 FoodExpress</div>
  <div class="nav-links">
    <form action="homeServlet" method="post" style="display: inline;">
      <button type="submit" class="nav-btn">Home</button>
    </form>

    <a href="#about" class="nav-btn">About Us</a>
    <a href="#contact" class="nav-btn">Contact</a>

    <form action="cart.jsp" method="post" style="display: inline;">
      <button type="submit" class="nav-btn">🛒 Cart</button>
    </form>

    <%-- If user is logged in --%>
    <%
      String username = (String) session.getAttribute("name");
      if (username != null) {
    %>
    <div class="user-menu">
      <button class="user-btn">
        👤 <%= username %> ⬇
      </button>
      <div class="dropdown-content">
        <form action="profile" method="post" style="margin: 0;">
          <button type="submit" class="dropdown-btn">Profile</button>
        </form>
        <form action="viewOrders" method="post" style="margin: 0;">
          <button type="submit" class="dropdown-btn">My Orders</button>
        </form>
        <form action="logout" method="post" style="margin: 0;">
          <button type="submit" class="dropdown-btn">Logout</button>
        </form>
      </div>
    </div>
    <% } else { %>
      <a href="login2.jsp" class="nav-btn">Login</a>
      <a href="Register.jsp" class="nav-btn">Signup</a>
    <% } %>
  </div>
</header>


	<!-- Hero Banner Section -->
	<section class="hero-banner">
		<h1>Hungry? Order Food Now! 🍕</h1>
		<p>Get your favorite meals delivered hot and fresh to your
			doorstep</p>
	</section>

	<!-- Offers Section -->
	<section class="offers-section">
		<h2 class="section-title">🎁 Today's Best Offers</h2>
		<div class="offers-container">
			<div class="offer-card">
				<span class="offer-badge">NEW USER</span>
				<div class="offer-title">50% OFF on First Order</div>
				<div class="offer-description">Valid on orders above ₹199. Max
					discount ₹100.</div>
				<div class="offer-code">USE: FIRST50</div>
			</div>

			<div class="offer-card">
				<span class="offer-badge">WEEKEND SPECIAL</span>
				<div class="offer-title">Flat ₹150 OFF</div>
				<div class="offer-description">On orders above ₹499. Valid
					till Sunday.</div>
				<div class="offer-code">USE: WEEKEND150</div>
			</div>

			<div class="offer-card">
				<span class="offer-badge">FREE DELIVERY</span>
				<div class="offer-title">Zero Delivery Charges</div>
				<div class="offer-description">On orders above ₹299. Limited
					period.</div>
				<div class="offer-code">USE: FREEDEL</div>
			</div>
		</div>
	</section>

	<!-- Food Categories Section -->
	<section class="categories-section">
		<div class="categories-container">
			<h2 class="section-title">🍽️ What's on Your Mind?</h2>
			<div class="categories-grid">


				<div class="category-card" onclick="filterByCategory('Pizza')">
					<div class="category-icon">🍕</div>
					<div class="category-name">Pizza & Italian</div>
				</div>

				<div class="category-card" onclick="filterByCategory('Burger')">
					<div class="category-icon">🍔</div>
					<div class="category-name">Burgers & Fast Food</div>
				</div>

				<div class="category-card"
					onclick="filterByCategory('Asian Fusion')">
					<div class="category-icon">🌮</div>
					<div class="category-name">Mexican & Asian Fusion</div>
				</div>

				<div class="category-card"
					onclick="filterByCategory('Fried Chicken')">
					<div class="category-icon">🍗</div>
					<div class="category-name">Fried Chicken & American</div>
				</div>

				<div class="category-card" onclick="filterByCategory('Biryani')">
					<div class="category-icon">🍛</div>
					<div class="category-name">Biryani & Indian</div>
				</div>

				<div class="category-card"
					onclick="filterByCategory('South Indian')">
					<div class="category-icon">🥘</div>
					<div class="category-name">South Indian</div>
				</div>

				<div class="category-card" onclick="filterByCategory('Café')">
					<div class="category-icon">☕</div>
					<div class="category-name">Cafés & Beverages</div>
				</div>

				<div class="category-card" onclick="filterByCategory('Dessert')">
					<div class="category-icon">🍰</div>
					<div class="category-name">Desserts & Ice Cream</div>
				</div>

				<div class="category-card" onclick="filterByCategory('BBQ')">
					<div class="category-icon">🍖</div>
					<div class="category-name">BBQ & Grills</div>
				</div>
				<div class="category-card" onclick="showAllRestaurants()">
					<div class="category-icon">🍽️</div>
					<div class="category-name">All Restaurants</div>
				</div>
			</div>
		</div>
	</section>



	<!-- Best Restaurants Section -->
	<section class="best-restaurants-section">
		<h2 class="section-title">⭐ Top Restaurants Near You</h2>
	</section>

	<div class="container">
		<%
        List<Restaurant> restaurant = (List<Restaurant>) request.getAttribute("AllRestaurants");
        if (restaurant != null && !restaurant.isEmpty()) {
            for (int i = 0; i < restaurant.size(); i++) {
                Restaurant res = restaurant.get(i);
    %>
		<form action="menu" method="post" style="display: block;">
			<input type="hidden" name="restaurantId"
				value="<%=res.getRestaurantId()%>">
			<button type="submit"
				style="all: unset; cursor: pointer; display: block; width: 100%;">
				<div class="restaurant-card">
					<% if (i < 3) { %>
					<span class="restaurant-badge">⭐ Popular</span>
					<% } %>
					<img alt="Restaurant Image" src="<%=res.getImagePath()%>"
						class="restaurant-image">
					<div class="restaurant-details">
						<div class="restaurant-name"><%=res.getName()%></div>
						<div class="restaurant-location">
							📍
							<%=res.getAddress()%></div>
						<div class="restaurant-cuisine-type"><%=res.getCusineType()%></div>
						<div class="restaurant-delivery-time">
							⏱ ETA:
							<%=res.getEta()%></div>
					</div>
				</div>
			</button>
		</form>

		<%
            }
        } else {
    %>
		<p style="text-align: center; color: #777; font-size: 1.1rem;">No
			restaurants available right now 🍽</p>
		<%
        }
    %>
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


	<script>
function showAllRestaurants() {
    const forms = document.querySelectorAll('.container form');
    forms.forEach(form => {
        form.style.display = 'block';
    });

    document.querySelector('.best-restaurants-section').scrollIntoView({
        behavior: 'smooth',
        block: 'start'
    });
}

function filterByCategory(category) {
    const forms = document.querySelectorAll('.container form');
    let foundMatch = false;

    forms.forEach(form => {
        const cuisine = form.querySelector('.restaurant-cuisine-type').textContent.trim();

        if (cuisine.toLowerCase().includes(category.toLowerCase())) {
            form.style.display = 'block';
            if (!foundMatch) {
                form.scrollIntoView({ behavior: 'smooth', block: 'center' });
                foundMatch = true;
            }
        } else {
            form.style.display = 'none';
        }
    });
}
</script>



</body>
</html>
