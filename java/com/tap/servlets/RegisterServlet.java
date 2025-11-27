package com.tap.servlets;

import java.io.IOException;

import com.tap.daoimpl.UserDAOimpl;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String name=req.getParameter("name");
		String username=req.getParameter("username");
		String password=req.getParameter("password");
		String email=req.getParameter("email");
		String phone=req.getParameter("phone");
		String address=req.getParameter("address");
		String role=req.getParameter("role");
		
		UserDAOimpl user=new UserDAOimpl();
		
		User u=new User(name, username, password, email, phone, address, role);
		
		
		int res=user.addUser(u);
		
		RequestDispatcher rd=req.getRequestDispatcher("login2.jsp");
		rd.forward(req, resp);
		
//		response.setContentType("text/html");
//		PrintWriter out = response.getWriter();
//		String name = request.getParameter("name");
//		String userName = request.getParameter("username");
//		String password = request.getParameter("password");
//		String email = request.getParameter("email");
//		String phone = request.getParameter("phone");
//		String address = request.getParameter("address");
//		String role = request.getParameter("role");
//		
//		UserImpl ui = new UserImpl();
//		User user = ui.getUser(email);
//		if(user == null) {
//			User u = new User(name, userName, password, email, phone, address, role);
//			ui.addUser(u);
//			RequestDispatcher rd = request.getRequestDispatcher("login.html");
//			rd.include(request, response);
//		}else {
//			RequestDispatcher req = request.getRequestDispatcher("mess.html");
//			req.include(request, response);
////			out.println("user already registereds!");
//		}
	
	}
	
	

}
