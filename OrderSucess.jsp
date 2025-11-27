<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="com.tap.model.*" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Order Successful</title>
  <style>
    :root{
      --bg:#fff7f1;
      --card:#ffffff;
      --accent:#fc8019;
      --muted:#555555;
    }
    *{box-sizing:border-box}
    body{
      margin:0;
      font-family:'Poppins',sans-serif;
      background:var(--bg);
      color:#333;
      display:flex;
      align-items:center;
      justify-content:center;
      min-height:100vh;
      padding:24px;
    }
    .card{
      background:var(--card);
      border-radius:16px;
      padding:36px;
      max-width:720px;
      width:100%;
      box-shadow:0 8px 24px rgba(0,0,0,0.1);
      display:grid;
      grid-template-columns:120px 1fr;
      gap:20px;
      align-items:center;
    }
    .badge{
      width:96px;
      height:96px;
      border-radius:50%;
      display:grid;
      place-items:center;
      background:rgba(252,128,25,0.1);
      border:2px solid rgba(252,128,25,0.3);
    }
    .check{width:56px;height:56px;display:block}
    h1{margin:0;font-size:22px;letter-spacing:-0.2px;color:#222}
    p{color:var(--muted);margin:8px 0 0}
    .meta{margin-top:14px;color:var(--muted);font-size:14px}
    .actions{margin-top:22px;display:flex;gap:12px}
    .btn{
      appearance:none;
      border:0;
      padding:10px 16px;
      border-radius:8px;
      font-weight:600;
      cursor:pointer;
      transition:background 0.3s,transform 0.2s;
    }
    .btn-primary{
      background:var(--accent);
      color:#fff;
    }
    .btn-primary:hover{
      background:#e67300;
      transform:translateY(-2px);
    }
    .btn-secondary{
      background:transparent;
      color:var(--accent);
      border:2px solid var(--accent);
    }
    .btn-secondary:hover{
      background:rgba(252,128,25,0.1);
    }
    .order-card{
      background:rgba(252,128,25,0.05);
      padding:12px;
      border-radius:10px;
      margin-top:12px;
    }
    small{color:var(--muted)}
    @media (max-width:560px){.card{grid-template-columns:1fr;text-align:center}.actions{justify-content:center}}
  </style>
</head>
<body>
  <main class="card" role="status" aria-live="polite">
    <div>
      <div class="badge" aria-hidden="true">
        <!-- success check -->
        <svg class="check" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
          <circle cx="12" cy="12" r="11" stroke="#fc8019" stroke-width="1.5" opacity="0.9" />
          <path d="M7.5 12.5l2.5 2.5L16.5 9" stroke="#fc8019" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
        </svg>
      </div>
    </div>

    <div>
      <h1>Order placed successfully 🎉</h1>
      <p>Your delicious food is on the way! Thank you for choosing us.</p>

		<% Order order=(Order)session.getAttribute("Order"); %>
		
      <div class="order-card" id="orderCard">
        <div><strong>Order ID:ORD-<%=order.getOrderId() %></strong> </div>
        <div class="meta"><small>Placed on--<%=order.getOrderDate() %></small></div>
      </div>

      <div class="actions">
        <form action="homeServlet" method="post">
        <button class="btn btn-primary" id="newOrderBtn" aria-label="Order new items">Order new items</button>
        </form>
        <form action="viewOrders" method="post">
        <button class="btn btn-secondary" id="viewOrderBtn" aria-label="View order details">View order</button>
        </form>
        
      </div>
    </div>
  </main>

  <script>
    function generateOrderId(){
      const t = Date.now().toString(36).toUpperCase();
      const r = Math.random().toString(36).slice(2,6).toUpperCase();
      return `ORD-${t.slice(-6)}-${r}`;
    }
    document.getElementById('orderId').textContent = generateOrderId();
    document.getElementById('orderDate').textContent = new Date().toLocaleString();

    document.getElementById('newOrderBtn').addEventListener('click', ()=>{
      window.location.href = './menu.html';
    });

    document.getElementById('viewOrderBtn').addEventListener('click', ()=>{
      alert('Order details:\n\n' + 'Order ID: ' + document.getElementById('orderId').textContent + '\nPlaced: ' + document.getElementById('orderDate').textContent);
    });
  </script>
</body>
</html>
