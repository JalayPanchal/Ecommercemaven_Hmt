package com.controller;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.util.DbConnection;

@WebServlet("/LoginPageController")
public class LoginPageController extends HttpServlet {
  
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // Step 2: Get form input
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Step 3: Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Step 4: Connect to DB
            Connection conn = DbConnection.getConnection();

            // Step 5: Check credentials
            String sql = "SELECT * FROM users WHERE email = ? AND password = ? AND active = TRUE";
            
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, email);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();
            HttpSession session = request.getSession();
            

            // Step 6: If valid
            if (rs.next()) {
                String role = rs.getString("role");
                int userId = rs.getInt("userId");
                session.setAttribute("userId", userId);

                // Step 7: Redirect according to role
                if ("USER".equals(role)) {
                    response.sendRedirect("userDashboard.jsp");
                } else if ("ADMIN".equals(role)) {
                    response.sendRedirect("admindashboard.jsp");
                } else {
                    response.sendRedirect("loginpage.jsp?error=invalid");
                }
            } else {
                response.sendRedirect("loginpage.jsp?error=invalid");
            }

       
        } catch (Exception e) {
            e.printStackTrace();
          
        }
    }
}