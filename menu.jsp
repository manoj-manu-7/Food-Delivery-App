<%@ page import="java.util.List, com.tap.model.Menu" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Restaurant Menu | Online Food Delivery</title>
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
        /* ---------- Header Styling ---------- */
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

/* ---------- Navigation Links ---------- */
.nav-links {
  display: flex;
  align-items: center;
  gap: 25px;
}

/* Common button + link style */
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
  text-decoration: none;
}

.nav-btn:hover {
  background-color: rgba(255, 255, 255, 0.2);
  transform: translateY(-1px);
}

.nav-btn:active {
  transform: scale(0.97);
}

/* Ensure forms align inline with links */
.nav-links form {
  display: inline;
}

/* ---------- User Dropdown ---------- */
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
  z-index: 10;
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
  transition: background 0.3s ease;
}

.dropdown-btn:hover {
  background-color: #ffe0b2;
}

.user-menu:hover .dropdown-content {
  display: block;
}

/* ---------- Responsive Adjustments ---------- */
@media (max-width: 700px) {
  header {
    flex-direction: column;
    align-items: flex-start;
  }

  .nav-links {
    flex-wrap: wrap;
    margin-top: 10px;
    gap: 15px;
  }
}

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

        /* ---------- Menu Section ---------- */
        .menu-container {
            display: grid;
        grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
        gap: 25px;
        padding: 30px;
        max-width: 1200px;
        margin: 0 auto;
        }

        .menu-card {
            background: #fff;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        transition: transform 0.2s ease, box-shadow 0.2s ease;
        text-decoration: none;
        color: #333;
        }

        .menu-card:hover {
           transform: translateY(-6px);
        box-shadow: 0 8px 18px rgba(0, 0, 0, 0.2);
        }

        .menu-card img {
           width: 100%;
        height: 180px;
        object-fit: cover;
        }

        .menu-content {
            padding: 15px;
        }

        .menu-content h3 {
           font-size: 18px;
        font-weight: 600;
        color: #ff6f00;
         margin: 0 0 6px;
    line-height: 1.3;
    
   
       
        }

        .menu-content p {
            color: #777;
        font-size: 14px;
        margin-bottom: 6px;
        }

        .menu-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .price {
            color: #ff6f00;
            font-weight: 600;
            font-size: 18px;
        }

        .rating {
            background-color: #4caf50;
            color: #fff;
            border-radius: 6px;
            padding: 3px 7px;
            font-size: 13px;
        }

        .availability {
            margin-top: 8px;
            font-size: 14px;
            color: #00796b;
        }

        .add-btn {
            display: block;
            width: 100%;
            text-align: center;
            background-color: #ff6f00;
            color: white;
            border: none;
            padding: 10px 0;
            font-size: 16px;
            font-weight: 600;
            border-radius: 0 0 15px 15px;
            cursor: pointer;
            transition: background-color 0.2s ease;
        }

        .add-btn:hover {
            background-color: #e65c00;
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
    <!-- ---------- Header ---------- -->
    <header>
  <div class="logo">🍽️ Our Delicious Menu</div>
  <div class="nav-links">
    <!-- Home Button -->
    <form action="homeServlet" method="post" style="display: inline;">
      <button type="submit" class="nav-btn">Home</button>
    </form>

    <!-- Other Links -->
    <a href="#about" class="nav-btn">About Us</a>
    <a href="#contact" class="nav-btn">Contact</a>

    <!-- Cart -->
    <form action="cart.jsp" method="post" style="display: inline;">
      <button type="submit" class="nav-btn">🛒 Cart</button>
    </form>

    <% 
      String username = (String) session.getAttribute("name");
      if (username != null) { 
    %>
      <!-- After Login -->
      <div class="user-menu">
        <button class="user-btn">👤 <%= username %> ⬇</button>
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
      <!-- Before Login -->
      <a href="login2.jsp" class="nav-btn">Login</a>
      <a href="Register.jsp" class="nav-btn">Signup</a>
    <% } %>
  </div>
</header>


    <!-- ---------- Menu Section ---------- -->
    <div class="menu-container">
        <%
            List<Menu> menuList = (List<Menu>) request.getAttribute("menuByRId");
            if (menuList != null && !menuList.isEmpty()) {
                for (Menu allMenu : menuList) {
        %>
            <div class="menu-card">
                <img src="<%= allMenu.getImagePath() %>" alt="<%= allMenu.getItemName() %>">
                <div class="menu-content">
                    <h3><%= allMenu.getItemName() %></h3>
                    <p><%= allMenu.getDescription() %></p>
                    <div class="menu-footer">
                        <span class="price">₹<%= allMenu.getPrice() %></span>
                        <span class="rating">⭐ <%= allMenu.getRatings() %></span>
                    </div>
                    <div class="availability">
                        <%= (allMenu.getIsAvailable() == 1) ? "✅ Available" : "❌ Not Available" %>
                    </div>
                </div>

                <!-- Add to Cart Form -->
                <form action="CartServlet" method="post">
                    <input type="hidden" name="menuId" value="<%= allMenu.getMenuId() %>">
                    <input type="hidden" name="restaurantId" value="<%= allMenu.getRestaurantId() %>">
                    <input type="hidden" name="quantity" value="1">
                    <input type="hidden" name="action" value="add">
                    <button type="submit" class="add-btn">🛒 Add to Cart</button>
                </form>
            </div>
        <%
                }
            } else {
        %>
        <p style="text-align:center; color:#777; font-size:1.1rem;">No menu items available right now 🍴</p>
        <%
            }
        %>
    </div>

    <!-- ---------- Footer ---------- -->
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
