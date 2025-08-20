package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.util.DbConnection;

@WebServlet("/deleteUserservlet")
public class deleteUserservlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userIdStr = request.getParameter("userId");

        if (userIdStr == null) {
            response.sendRedirect("adminDashboard.jsp?error=missing");
            return;
        }

        try {
            int userId = Integer.parseInt(userIdStr);

            String sql = "DELETE FROM users WHERE userId = ?";

            try (Connection con = DbConnection.getConnection();
                 PreparedStatement pstmt = con.prepareStatement(sql)) {

                pstmt.setInt(1, userId);
                int deleted = pstmt.executeUpdate();
                if (deleted == 1) {
                    response.sendRedirect("adminDashboard.jsp?success=deleted");
                } else {
                    response.sendRedirect("adminDashboard.jsp?error=notfound");
                }
            }
        } catch (NumberFormatException nfe) {
            response.sendRedirect("adminDashboard.jsp?error=invalid");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?error=server");
        }
    }
}
