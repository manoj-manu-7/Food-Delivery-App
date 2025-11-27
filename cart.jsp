<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.tap.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Your Cart | Food Delivery</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #fffdf7;
        margin: 0;
        padding-bottom: 90px;
    }

    /* ---------- Header ---------- */
    header {
        background-color: #ff6f00;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.15);
    }

    .logo {
        font-size: 24px;
        font-weight: bold;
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
        background-color: rgba(255,255,255,0.2);
    }
    /* ---------- Unified Navigation Button Style ---------- */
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

/* Hover effect – same as navbar links */
.nav-btn:hover {
  background-color: rgba(255, 255, 255, 0.2);
  transform: translateY(-1px);
}

/* Click animation */
.nav-btn:active {
  transform: scale(0.97);
}

/* Keep alignment consistent in headers */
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

    /* ---------- Cart Styles ---------- */
    .cart-header {
        background: #ff5200;
        color: white;
        padding: 15px 25px;
        font-size: 20px;
        font-weight: 600;
    }

    .cart-container {
        max-width: 800px;
        margin: 20px auto;
        background: white;
        border-radius: 15px;
        padding: 15px 20px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.08);
    }

    .cart-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        border-bottom: 1px solid #eee;
        padding: 15px 0;
    }

    .cart-item:last-child {
        border-bottom: none;
    }

    .item-info {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .item-info img {
        width: 70px;
        height: 70px;
        border-radius: 10px;
        object-fit: cover;
    }

    .item-details h5 {
        margin: 0;
        font-size: 17px;
        font-weight: 600;
    }

    .item-details p {
        margin: 3px 0;
        color: #666;
        font-size: 14px;
    }

    .quantity-controls {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .quantity-controls button {
        background: none;
        border: 1px solid #ff5200;
        color: #ff5200;
        border-radius: 50%;
        width: 30px;
        height: 30px;
        font-weight: bold;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .quantity-controls button:hover {
        background: #ff5200;
        color: white;
    }

    .quantity-controls span {
        font-size: 16px;
        font-weight: 500;
    }

    .item-price {
        font-weight: 600;
        font-size: 16px;
    }

    .btn-remove {
        border: none;
        background: none;
        color: red;
        font-size: 14px;
        margin-top: 5px;
        cursor: pointer;
    }

    .cart-summary {
        padding: 15px 0;
        text-align: right;
        font-size: 18px;
        font-weight: 600;
    }

    .bottom-bar {
        position: fixed;
        bottom: 0;
        left: 0;
        right: 0;
        background: white;
        border-top: 1px solid #eee;
        padding: 15px 20px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 -2px 10px rgba(0,0,0,0.08);
    }

    .bottom-bar h5 {
        margin: 0;
        font-weight: 600;
    }

    .checkout-btn {
        background: #ff5200;
        color: white;
        border: none;
        border-radius: 8px;
        padding: 10px 20px;
        font-weight: 600;
        font-size: 16px;
        transition: all 0.2s ease;
    }

    .checkout-btn:hover {
        background: #e44800;
    }

    .checkout-btn.add-more {
        background: #4CAF50;
    }

    .checkout-btn.add-more:hover {
        background: #43a047;
    }

    .add-items {
        text-align: center;
        margin-top: 30px;
    }
    .green-btn {
    background-color: #28a745; /* ✅ Swiggy/Zomato-like green */
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 8px;
    font-weight: 600;
    font-size: 15px;
    cursor: pointer;
    transition: all 0.3s ease;
    box-shadow: 0 4px 10px rgba(0, 128, 0, 0.2);
}

.green-btn:hover {
    background-color: #218838; /* darker green on hover */
    transform: translateY(-2px);
    box-shadow: 0 6px 14px rgba(0, 128, 0, 0.3);
}

.green-btn:active {
    transform: translateY(0);
    box-shadow: 0 3px 6px rgba(0, 128, 0, 0.2);
}

    

    .add-items a {
        text-decoration: none;
        background: #4CAF50;
        color: white;
        padding: 10px 20px;
        border-radius: 8px;
        font-weight: 600;
    }

    .add-items a:hover {
        background: #43a047;
        
        /* Orange Theme Modal Styles */
.modal-content {
    border-radius: 15px;
    border: none;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
}

.modal-header {
    background-color: #ff6f00 !important;
    color: white;
    border-radius: 15px 15px 0 0;
    padding: 20px 25px;
    border-bottom: none;
}

.modal-title {
    font-weight: 600;
    font-size: 22px;
}

.btn-close {
    filter: brightness(0) invert(1);
    opacity: 1;
}

.btn-close:hover {
    opacity: 0.8;
}

.modal-body {
    padding: 30px 25px;
}

.form-label {
    font-weight: 500;
    color: #333;
    margin-bottom: 8px;
}

.form-control {
    border: 1px solid #ddd;
    border-radius: 8px;
    padding: 10px 15px;
    font-size: 15px;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

.form-control:focus {
    border-color: #ff6f00;
    box-shadow: 0 0 0 3px rgba(255, 111, 0, 0.1);
    outline: none;
}

.btn-orange {
    background-color: #ff6f00;
    color: white;
    border: none;
    border-radius: 8px;
    padding: 12px 20px;
    font-weight: 600;
    font-size: 16px;
    transition: background-color 0.3s ease, transform 0.2s ease;
}

.btn-orange:hover {
    background-color: #e65100;
    color: white;
    transform: translateY(-2px);
}

.btn-orange:active {
    transform: translateY(0);
}
    }
</style>
</head>
<body>

<!-- 🔸 Header Section -->
<header>
    <div class="logo">🛍️ Your Cart</div>
    <div class="nav-links">
       <form action="homeServlet" method="post" style="display:inline;">
  <button type="submit" class="nav-btn">Home</button>
</form>


        <% String username = (String) session.getAttribute("name"); %>
        <% if (username != null) { %>
        <div class="user-menu">
            <button class="user-btn">👤<%= username %> ⬇</button>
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
            <a href="login2.jsp">Login</a>
            <a href="Register.jsp">Signup</a>
        <% } %>
    </div>
</header>

<!-- 🔸 Cart Content -->
<div class="cart-container">
<%
    Cart cart = (Cart) session.getAttribute("cart");
    Integer restaurantId = (Integer) session.getAttribute("restaurantId");

    if (cart != null && !cart.getItems().isEmpty()) {
        for (CartItem item : cart.getItems().values()) {
%>
    <div class="cart-item">
        <div class="item-info">
        
            <img src=<%=item.getGetImagePath() %> alt="<%=item.getName() %>">
       
            <div class="item-details">
                <h5><%= item.getName() %></h5>
                <p>Delicious and freshly made</p>

                <form action="CartServlet" method="post">
                    <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                    <input type="hidden" name="action" value="remove">
                    <button class="btn-remove">Remove</button>
                </form>
            </div>
        </div>

        <div>
            <div class="quantity-controls">
                <form action="CartServlet" method="post" style="display:inline;">
                    <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
                    <button>-</button>
                </form>

                <span><%= item.getQuantity() %></span>

                <form action="CartServlet" method="post" style="display:inline;">
                    <input type="hidden" name="menuId" value="<%= item.getItemId() %>">
                    <input type="hidden" name="restaurantId" value="<%= item.getRestaurantId() %>">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
                    <button>+</button>
                </form>
            </div>
            <div class="item-price">₹<%= item.getPrice() %></div>
        </div>
    </div>
<%
        }
%>

    <div class="cart-summary">
        Total: ₹<%= cart.getTotalPrice() %>
    </div>
</div>

<!-- 🔸 Sticky Bottom Bar -->
<div class="bottom-bar">
    <h5>Total: ₹<%= cart.getTotalPrice() %></h5>

    <div>
        <form action="menu" method="post" style="display:inline;">
            <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
            <button type="submit" class="checkout-btn add-more" style="margin-right:10px;">➕ Add More Items</button>
        </form>

        <!-- 🔹 Modified Checkout Button -->
<form id="checkoutForm" action="addressbyuser" method="post" style="display:inline;">
    <button type="button" class="checkout-btn" id="checkoutBtn">
        Proceed to Checkout
    </button>
</form>

    </div>
</div>

<%
    } else {
%>
    <p style="text-align: center; color: #757575;">Your cart is empty.</p>
    <div class="add-items">
    <%if(session.getAttribute("restaurantId")==null){ %>
<form action="homeServlet" method="post" style="display:inline;">
    <button type="submit" class="green-btn">Add Items</button>
</form>

    <%}else{ %>
			<form action="menu" method="post" style="display:inline;">
    <input type="hidden" name="restaurantId" value="<%= session.getAttribute("restaurantId") %>">
    <button type="submit" class="green-btn">Add Items</button>
</form>


			
        <%} %>
    </div>
<%
    }
%>

<!-- 🔹 Login Modal (Popup) -->




<div class="modal fade" id="loginModal" tabindex="-1" aria-labelledby="loginModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="loginModalLabel">🍴 Login to Continue</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form action="login" method="post">
          <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
          </div>
          <button type="submit" class="btn btn-orange w-100">Login</button>
        </form>
        <div class="text-center mt-3">
          <small class="text-muted">Don't have an account? <a href="Register.jsp" style="color: #ff6f00; font-weight: 600;">Sign up</a></small>
        </div>
      </div>
    </div>
  </div>
</div>




<script>
    const checkoutBtn = document.getElementById("checkoutBtn");
    const checkoutForm = document.getElementById("checkoutForm");

    checkoutBtn.addEventListener("click", function() {
        <% if (username == null) { %>
            // 🔹 User not logged in → show login popup
            var loginModal = new bootstrap.Modal(document.getElementById('loginModal'));
            loginModal.show();
        <% } else { %>
            // 🔹 User is logged in → submit form via POST
            checkoutForm.submit();
        <% } %>
    });
</script>


</body>
</html>
