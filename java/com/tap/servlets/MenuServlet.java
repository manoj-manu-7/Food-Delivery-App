package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		String rId=req.getParameter("restaurantId");
		HttpSession session=req.getSession();
		session.setAttribute("RESTAURANTID", rId);
		
		if(rId==null) {
			RequestDispatcher rd=req.getRequestDispatcher("homeServlet");
			rd.forward(req, resp);
		}
		else {
			MenuDAOImpl menu=new MenuDAOImpl();
			
			List<Menu> m=menu.getMenuByRestaurantId(Integer.parseInt(rId));
			req.setAttribute("menuByRId", m);
			RequestDispatcher rd=req.getRequestDispatcher("menu.jsp");
			rd.forward(req, resp);
		}
	}
}
