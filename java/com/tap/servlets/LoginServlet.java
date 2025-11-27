package com.tap.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import com.tap.daoimpl.UserDAOimpl;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		resp.setContentType("text/html");
		String email=req.getParameter("email");
		String password=req.getParameter("password");
		
		PrintWriter out=resp.getWriter();
		HttpSession session=req.getSession();
		
		

	
		
		
		UserDAOimpl user=new UserDAOimpl();
		User u= user.getUserByEmail(email);
				
		if(u!=null) {
			if(email.equals(u.getEmail())  && password.equals(u.getPassword())) {
				String name=u.getName();
				session.setAttribute("user", u);
				session.setAttribute("name", name);
				RequestDispatcher rd=req.getRequestDispatcher("homeServlet");
				rd.forward(req, resp);
				
			}
			else {
				out.println("Invalid User Id /Password");
				RequestDispatcher rd=req.getRequestDispatcher("login2.jsp");
				rd.include(req, resp);

			}
		}
		
		
	}

}
