package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.AddressDAOImpl;
import com.tap.model.Address;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addressbyuser")
public class ViewAddressServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session=req.getSession();
		User user=(User)session.getAttribute("user");
		
		if(user==null){
			RequestDispatcher rd=req.getRequestDispatcher("login2.jsp");
			rd.forward(req, resp);
		}
		else {
		AddressDAOImpl address=new AddressDAOImpl();
		List<Address>allAddress=address.getAddressByUserId(user.getUser_id());
		req.setAttribute("address", allAddress);
		
		RequestDispatcher rd=req.getRequestDispatcher("Checkout.jsp");
		rd.include(req, resp);
	}
	}
	
}
