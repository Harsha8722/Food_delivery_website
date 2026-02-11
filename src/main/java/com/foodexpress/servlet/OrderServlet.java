package com.foodexpress.servlet;

import com.foodexpress.dao.OrderDAO;
import com.foodexpress.model.Order;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * Servlet for order placement
 */
@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response

) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        try {
            int userId = (Integer) session.getAttribute("userId");
            int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
            
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String city = request.getParameter("city");
            String zip = request.getParameter("zip");
            String instructions = request.getParameter("instructions");
            
            double subtotal = Double.parseDouble(request.getParameter("subtotal"));
            double deliveryFee = 3.99;
            double tax = subtotal * 0.08;
            double totalAmount = subtotal + deliveryFee + tax;
            
            // Generate order number
            String orderNumber = "ORD" + new SimpleDateFormat("yyyyMMddHHmmss").format(new Date()) + userId;
            
            Order order = new Order(userId, restaurantId, orderNumber);
            order.setStatus("pending");
            order.setSubtotal(subtotal);
            order.setDeliveryFee(deliveryFee);
            order.setTax(tax);
            order.setTotalAmount(totalAmount);
            order.setDeliveryAddress(address);
            order.setDeliveryCity(city);
            order.setDeliveryZip(zip);
            order.setDeliveryInstructions(instructions);
            order.setPaymentMethod("card");
            order.setPaymentStatus("completed");
            
            int orderId = orderDAO.createOrder(order);
            
            if (orderId > 0) {
                session.setAttribute("lastOrderNumber", orderNumber);
                response.sendRedirect("orderTracking.jsp?orderNumber=" + orderNumber);
            } else {
                request.setAttribute("error", "Failed to place order. Please try again.");
                request.getRequestDispatcher("checkout.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
}
