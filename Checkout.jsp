<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.model.*, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Checkout | Food Delivery</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #fffdf7;
        padding-bottom: 80px;
    }

    .checkout-header {
        background: #ff5200;
        color: white;
        padding: 15px 25px;
        font-size: 22px;
        font-weight: 600;
    }

    .checkout-container {
        max-width: 800px;
        margin: 30px auto;
        background: white;
        border-radius: 15px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        padding: 25px 30px;
    }

    h4 {
        color: #ff5200;
        font-weight: 600;
        margin-bottom: 15px;
    }

    .address-box {
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 12px;
        margin-bottom: 10px;
        transition: all 0.2s ease;
    }

    .address-box:hover {
        border-color: #ff5200;
        background: #fff3ed;
    }

    .payment-option {
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 12px;
        margin-bottom: 10px;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .payment-option:hover {
        border-color: #ff5200;
        background: #fff3ed;
    }

    .bottom-bar {
        position: fixed;
        bottom: 0;
        left: 0;
        right: 0;
        background: white;
        border-top: 1px solid #eee;
        padding: 15px 25px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 -2px 10px rgba(0,0,0,0.08);
    }

    .bottom-bar h5 {
        margin: 0;
        font-weight: 600;
    }

    .btn-place-order {
        background: #ff5200;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 16px;
        transition: all 0.2s ease;
    }

    .btn-place-order:hover {
        background: #e44800;
    }

    .add-address-btn {
        color: #ff5200;
        cursor: pointer;
        font-weight: 500;
    }

    #newAddressForm {
        display: none;
        margin-top: 15px;
    }
</style>
</head>

<body>
<div class="checkout-header">🧾 Checkout</div>

<div class="checkout-container">
    <form id="checkoutForm" action="checkoutServlet" method="post" onsubmit="return validateAddressSelection()">

        <h4>Delivery Address</h4>

        <%
            List<Address> addressList = (List<Address>) request.getAttribute("address");
            if (addressList != null && !addressList.isEmpty()) {
                for (Address place : addressList) {
        %>
            <div class="address-box">
                <input type="radio" name="selectedAddressId" value="<%=place.getAddressId() %>" onclick="disableNewAddressForm()">
                <strong><%=place.getName()%></strong><br>
                <%=place.getAddress()%>, <%=place.getCity()%> - <%=place.getPincode()%><br>
                📞 <%=place.getPhone()%>
            </div>
        <%      }
            } else { %>
            <p>No saved addresses found. Please add a new address below 👇</p>
        <% } %>

        <div class="add-address-btn mt-2" onclick="enableNewAddressForm()">➕ Add New Address</div>

        <!-- New Address Form -->
        <div id="newAddressForm">
            <div class="mb-3 mt-3">
                <label>Full Name</label>
                <input type="text" name="name" class="form-control">
            </div>
            <div class="mb-3">
                <label>Phone Number</label>
                <input type="text" name="phone" class="form-control" pattern="[0-9]{10}">
            </div>
            <div class="mb-3">
                <label>Address Line</label>
                <textarea name="address" class="form-control" rows="3"></textarea>
            </div>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label>City</label>
                    <input type="text" name="city" class="form-control">
                </div>
                <div class="col-md-6 mb-3">
                    <label>Pincode</label>
                    <input type="text" name="pincode" class="form-control" pattern="[0-9]{6}">
                </div>
            </div>
        </div>

        <h4 class="mt-4">Payment Mode</h4>
        <div class="payment-option">
            <input type="radio" name="paymentMode" value="COD" required> Cash on Delivery
        </div>
        <div class="payment-option">
            <input type="radio" name="paymentMode" value="UPI"> UPI (Google Pay / PhonePe / Paytm)
        </div>
        <div class="payment-option">
            <input type="radio" name="paymentMode" value="Card"> Credit / Debit Card
        </div>

        <%
            Cart cart = (Cart) session.getAttribute("cart");
            double total = (cart != null) ? cart.getTotalPrice() : 0;
        %>

        <div class="bottom-bar">
            <h5>Total Payable: ₹<%= total %></h5>
            <button type="submit" class="btn-place-order">Place Order</button>
        </div>
    </form>
</div>

<script>
    const newAddressForm = document.getElementById("newAddressForm");
    const radios = document.getElementsByName("selectedAddressId");

    function enableNewAddressForm() {
        newAddressForm.style.display = "block";
        radios.forEach(r => r.checked = false);
    }

    function disableNewAddressForm() {
        newAddressForm.style.display = "none";
        newAddressForm.querySelectorAll("input, textarea").forEach(e => e.value = "");
    }

    function validateAddressSelection() {
        const selectedExisting = Array.from(radios).some(r => r.checked);
        const filledNew = Array.from(newAddressForm.querySelectorAll("input, textarea"))
                              .some(e => e.value.trim() !== "");

        if (!selectedExisting && !filledNew) {
            alert("Please select an existing address or add a new one.");
            return false;
        }

        if (selectedExisting && filledNew) {
            alert("Please use only one option: either select an existing address OR add a new one.");
            return false;
        }

        return true;
    }
</script>

</body>
</html>
