<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    HttpSession currentSession = request.getSession(false);
    Integer userId = (currentSession != null) ? (Integer) currentSession.getAttribute("userId") : null;
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; font-family: "Inter", sans-serif; padding: 2rem; }
        .checkout-header { text-align: center; font-size: 2rem; margin-bottom: 2rem; color: #343a40; }
        .checkout-card { background: #fff; border-radius: 12px; padding: 1rem; margin-bottom: 1rem;
                         box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .checkout-card h5 { margin-bottom: 0.5rem; }
        .summary-card { background: #fff; border-radius: 12px; padding: 1.5rem;
                        box-shadow: 0 5px 15px rgba(0,0,0,0.1); margin-top: 1rem; }
        .btn-place-order { background: linear-gradient(135deg,#ff9900,#ff6600); border: none; color: #fff;
                           padding: 0.8rem 1.5rem; border-radius: 8px; font-size: 1.1rem; font-weight: bold; }
        .btn-place-order:hover { opacity: 0.9; }
    </style>
</head>
<body>
    <h2 class="checkout-header">Checkout</h2>
    <div class="container">
        <div class="row">
            <div class="col-md-8">
                <%
                    try (Connection conn = com.util.DbConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement(
                             "SELECT p.productName, p.category, p.price " +
                             "FROM cart c JOIN products p ON c.productId = p.productId " +
                             "WHERE c.userId = ?")) {

                        ps.setInt(1, userId);
                        ResultSet rs = ps.executeQuery();

                        boolean hasItems = false;
                        double totalPrice = 0;

                        while (rs.next()) {
                            hasItems = true;
                            String name = rs.getString("productName");
                            String category = rs.getString("category");
                            double price = rs.getDouble("price");
                            totalPrice += price;
                %>
                <div class="checkout-card">
                    <h5><%= name %></h5>
                    <p>Category: <%= category %></p>
                    <p>Price: $<%= String.format("%.2f", price) %></p>
                </div>
                <%
                        }

                        if (!hasItems) {
                %>
                <p>Your cart is empty! <a href="productlist.jsp">Shop Now</a></p>
                <%
                        } else {
                %>
            </div>
            <div class="col-md-4">
                <div class="summary-card">
                    <h4>Order Summary</h4>
                    <hr>
                    <p>Total Items: <!-- You can calculate item count if needed --></p>
                    <p><strong>Total Price: $<%= String.format("%.2f", totalPrice) %></strong></p>
                    <form action="placeorder.jsp" method="post">
                        <button type="submit" class="btn-place-order w-100">Place Your Order</button>
                    </form>
                </div>
            </div>
                <%
                        }
                    } catch (Exception e) {
                        out.println("<p class='text-danger'>Error loading checkout: " + e.getMessage() + "</p>");
                    }
                %>
        </div>
    </div>
</body>
</html>
