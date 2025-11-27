package com.tap.servlets;

import java.io.IOException;

import com.tap.dao.AddressDAO;
import com.tap.dao.OrderDAO;
import com.tap.daoimpl.AddressDAOImpl;
import com.tap.daoimpl.OrderDAOImpl;
import com.tap.daoimpl.OrderItemDAOImpl;
import com.tap.model.Address;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkoutServlet")
public class CheckoutServlet extends HttpServlet {
	private OrderDAO orderDAO;
	
	@Override
	public void init() throws ServletException {
		orderDAO=new OrderDAOImpl();
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session=req.getSession();
		Cart cart=(Cart)session.getAttribute("cart");
		User user=(User)session.getAttribute("user");
		
		String addId=req.getParameter("selectedAddressId");

		
		if(user==null) {
			RequestDispatcher rd=req.getRequestDispatcher("login2.jsp");
			rd.forward(req, resp);
		}
		
		if(cart!=null && user!=null && !cart.getItems().isEmpty()) {
			if(addId==null ){
				String name=req.getParameter("name");
				String phone=req.getParameter("phone");
				String address=req.getParameter("address");
				String city=req.getParameter("city");
				int pincode=Integer.parseInt(req.getParameter("pincode"));
				
				Address a=new Address(user.getUser_id(),name,phone,address,city,pincode);
				AddressDAO addressImp=new AddressDAOImpl();
				addressImp.addAddress(a);
			}
			
			

//			Order order=new Order();
//			order.setUserId(user.getUser_id());
//			order.setRestaurantId((int)session.getAttribute("restaurantId"));
//			order.setStatus("Completed");
//			order.setPaymentMode(paymentMode);
			String paymentMode=req.getParameter("paymentMode");
			float totalAmount=0;
			for(CartItem item: cart.getItems().values()) {
				totalAmount+=item.getPrice()*item.getQuantity();
			}
//			order.setTotalAmount(totalAmount);
			
			Order order=new Order( user.getUser_id(),  (int)session.getAttribute("restaurantId"),  totalAmount,  "Delivered",  paymentMode);
			int orderId=orderDAO.addOrder(order);
			Order o=orderDAO.getOrder(orderId);
			
			for(CartItem item: cart.getItems().values() ) {
				int itemId=item.getItemId();
				int quantity=item.getQuantity();
				float totalprice=item.getPrice();
				
				OrderItem orderItem=new OrderItem(orderId,itemId,quantity,totalprice);
				
				OrderItemDAOImpl orderI=new OrderItemDAOImpl();
				orderI.addOrderItem(orderItem);
				
				
			}
			session.removeAttribute("cart");
			session.removeAttribute("restaurantId");
			session.setAttribute("order", order);
			session.setAttribute("Order", o);
			
			
			
			
			resp.sendRedirect("OrderSucess.jsp");
			}else {
				RequestDispatcher rd=req.getRequestDispatcher("cart.jsp");
				rd.include(req, resp);
		}
		
		
	}

}
