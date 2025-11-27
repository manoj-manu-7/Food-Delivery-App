package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.AddressDAOImpl;
import com.tap.daoimpl.OrderDAOImpl;
import com.tap.model.Address;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session=req.getSession();
		User user=(User)session.getAttribute("user");
		
		if(user==null) {
			resp.sendRedirect("LoginHome.jsp");
		}
		else{
			
			AddressDAOImpl address=new AddressDAOImpl();
			List<Address> addresses=address.getAddressByUserId(user.getUser_id());
			session.setAttribute("intitalAddress", addresses);
			
			OrderDAOImpl ordeer=new OrderDAOImpl();
			List<Order> order=ordeer.getAllOrderByUserId(user.getUser_id());
			session.setAttribute("ords", order);
			
			resp.setContentType("text/html");
			RequestDispatcher rd=req.getRequestDispatcher("profile.jsp");
			rd.forward(req, resp);
		}
		
		
	}

}
