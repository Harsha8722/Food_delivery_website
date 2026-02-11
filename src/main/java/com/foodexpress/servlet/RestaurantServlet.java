package com.foodexpress.servlet;

import com.foodexpress.dao.RestaurantDAO;
import com.foodexpress.model.Restaurant;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

/**
 * Servlet for fetching restaurants
 */
@WebServlet("/RestaurantServlet")
public class RestaurantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RestaurantDAO restaurantDAO = new RestaurantDAO();
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            String query = request.getParameter("query");
            List<Restaurant> restaurants = restaurantDAO.searchRestaurants(query);
            request.setAttribute("restaurants", restaurants);
        } else {
            List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
            request.setAttribute("restaurants", restaurants);
        }
        
        request.getRequestDispatcher("restaurants.jsp").forward(request, response);
    }
}
