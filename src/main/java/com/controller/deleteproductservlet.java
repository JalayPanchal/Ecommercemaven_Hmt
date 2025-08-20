package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.util.DbConnection;

@WebServlet("/deleteproductservlet")
public class deleteproductservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productIdStr = request.getParameter("productId");

        if (productIdStr == null) {
            response.sendRedirect("productList.jsp?error=missing");
            return;
        }

        try {
            int productId = Integer.parseInt(productIdStr);

            String sql = "DELETE FROM products WHERE productId = ?";

            try (Connection con = DbConnection.getConnection();
                 PreparedStatement pstmt = con.prepareStatement(sql)) {

                pstmt.setInt(1, productId);
                int deleted = pstmt.executeUpdate();
                if (deleted == 1) {
                    response.sendRedirect("productlist.jsp?success=deleted");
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
