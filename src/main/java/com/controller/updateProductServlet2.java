package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.util.DbConnection;

@WebServlet("/updateProductServlet")
public class updateProductServlet2 extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productName = request.getParameter("productName");
        String category = request.getParameter("category");
        String priceStr = request.getParameter("price");
        String qtyStr = request.getParameter("quantity"); // make sure your form uses name="quantity"
        String productIdStr = request.getParameter("productId");

        // Basic presence check
        if (productName == null || category == null || priceStr == null || qtyStr == null || productIdStr == null) {
            response.sendRedirect("productlist.jsp?error=missing");
            return;
        }

        try {
            double price = Double.parseDouble(priceStr);
            int quantity = Integer.parseInt(qtyStr);
            int productId = Integer.parseInt(productIdStr);

            if (price < 0 || quantity < 0) {
                response.sendRedirect("productlist.jsp?error=negative");
                return;
            }

            String sql = "UPDATE products SET productName = ?, category = ?, price = ?, quantity = ? WHERE productId = ?";

            try (Connection con = DbConnection.getConnection();
                 PreparedStatement pstmt = con.prepareStatement(sql)) {

                pstmt.setString(1, productName);
                pstmt.setString(2, category);
                pstmt.setDouble(3, price);
                pstmt.setInt(4, quantity);
                pstmt.setInt(5, productId);

                int updated = pstmt.executeUpdate();
                if (updated == 1) {
                    response.sendRedirect("productlist.jsp?success=updated");
                } else {
                    response.sendRedirect("productlist.jsp?error=notfound");
                }
            }
        } catch (NumberFormatException nfe) {
            response.sendRedirect("productlist.jsp?error=invalid");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("productlist.jsp?error=server");
        }
    }
}

