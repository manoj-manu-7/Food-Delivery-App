package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.dao.MenuDAO;
import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        Integer currentRestaurantId = (Integer) session.getAttribute("restaurantId");
        int newRestaurantId = Integer.parseInt(req.getParameter("restaurantId"));

        if (cart == null || currentRestaurantId == null || !currentRestaurantId.equals(newRestaurantId)) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("restaurantId", newRestaurantId);
        }

        String action = req.getParameter("action");

        if ("add".equals(action)) {
            addItemToCart(req, cart);
        } else if ("update".equals(action)) {
            updateCartItems(req, cart);
        } else if ("remove".equals(action)) {
            removeCartItems(req, cart);
        }

        
        MenuDAOImpl menu=new MenuDAOImpl();
		
		List<Menu> m=menu.getMenuByRestaurantId(newRestaurantId);
		req.setAttribute("menuByRId", m);
        RequestDispatcher rd = req.getRequestDispatcher("cart.jsp");
        rd.forward(req, resp);
    }

    private void addItemToCart(HttpServletRequest request, Cart cart) {
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        int menuId = Integer.parseInt(request.getParameter("menuId"));

        MenuDAO menus = new MenuDAOImpl();
        Menu menuItems = menus.getMenu(menuId);

        if (menuItems != null) {
            CartItem item = new CartItem(
                    menuId,
                    menuItems.getRestaurantId(),
                    menuItems.getItemName(),
                    menuItems.getPrice(),
                    quantity,
                    menuItems.getImagePath()
            );
            cart.addItem(item);
        }
    }

    private void updateCartItems(HttpServletRequest request, Cart cart) {
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        int menuId = Integer.parseInt(request.getParameter("menuId"));
        cart.updateItem(menuId, quantity);
    }

    private void removeCartItems(HttpServletRequest request, Cart cart) {
        int menuId = Integer.parseInt(request.getParameter("menuId"));
       
        cart.removeItem(menuId);
    }
}
