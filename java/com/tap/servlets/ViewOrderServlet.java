package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.OrderDAOImpl;
import com.tap.model.Order;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/viewOrders")
public class ViewOrderServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		HttpSession session=req.getSession();
		User user=(User)session.getAttribute("user");
		if(user!=null) {
		
		OrderDAOImpl order=new OrderDAOImpl();
		List<Order> orders=order.getAllOrderByUserId(user.getUser_id());
		
		
		req.setAttribute("orderss", orders);
		
		resp.setContentType("text/html");
		RequestDispatcher rd=req.getRequestDispatcher("viewOrders.jsp");
		rd.include(req, resp);
		}else {
			resp.sendRedirect("login2.jsp");
		}
		
		
	}

}
