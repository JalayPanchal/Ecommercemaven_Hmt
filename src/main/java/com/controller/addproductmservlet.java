package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/addproductmservlet")
public class addproductmservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Ensure proper encoding if form submits UTF-8
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String productName = request.getParameter("productName");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity"); // make sure your form uses name="quantity"

        String message;
        boolean success = false;

        // Basic validation
        if (productName == null || productName.isBlank() ||
            category == null || category.isBlank() ||
            priceStr == null || priceStr.isBlank() ||
            quantityStr == null || quantityStr.isBlank()) {

            message = "All fields are required.";
        } else {
            double price = 0;
            int quantity = 0;
            try {
                price = Double.parseDouble(priceStr);
                quantity = Integer.parseInt(quantityStr);

                if (price < 0 || quantity < 0) {
                    message = "Price and quantity must be non-negative.";
                } else {
                    String sql = "INSERT INTO products (productName, category, price, quantity) VALUES (?, ?, ?, ?)";
                    try (Connection c = DbConnection.getConnection();
                         PreparedStatement pstmt = c.prepareStatement(sql)) {

                        pstmt.setString(1, productName);
                        pstmt.setString(2, category);
                        pstmt.setDouble(3, price);
                        pstmt.setInt(4, quantity);

                        int affected = pstmt.executeUpdate();
                        if (affected == 1) {
                            message = "Product added successfully.";
                            success = true;
                        } else {
                            message = "Failed to add product.";
                        }
                    }
                }
            } catch (NumberFormatException nfe) {
                message = "Price must be a number (e.g., 12.99) and quantity an integer.";
            } catch (Exception e) {
                e.printStackTrace(); // log for debugging
                message = "Server error: " + e.getMessage();
            }
        }

        // Forward back to JSP with message
        request.setAttribute("message", message);
        request.setAttribute("success", success);
        RequestDispatcher rd = request.getRequestDispatcher("addProduct.jsp");
        rd.forward(request, response);
    }
}
