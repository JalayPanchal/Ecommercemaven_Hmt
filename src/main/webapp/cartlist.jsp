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

    // ✅ Remove item
    String removeId = request.getParameter("removeId");
    if (removeId != null && !removeId.isEmpty()) {
        try (Connection conn = com.util.DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM cart WHERE cartId = ?")) {
            ps.setInt(1, Integer.parseInt(removeId));
            ps.executeUpdate();
        } catch (Exception e) {
            out.println("<p class='text-danger'>Error removing item: " + e.getMessage() + "</p>");
        }
        response.sendRedirect("cartlist.jsp");
        return;
    }

    // ✅ Checkout → insert into orders + clear cart
    String checkout = request.getParameter("checkout");
    boolean orderPlaced = false;
    if (checkout != null) {
        try (Connection conn = com.util.DbConnection.getConnection()) {
            conn.setAutoCommit(false); // transaction

            // 1. Get all cart items
            PreparedStatement psGet = conn.prepareStatement(
                "SELECT c.productId, p.price " +
                "FROM cart c JOIN products p ON c.productId = p.productId " +
                "WHERE c.userId = ?");
            psGet.setInt(1, userId);
            ResultSet rs = psGet.executeQuery();

            // 2. Insert into orders
            PreparedStatement psInsert = conn.prepareStatement(
                "INSERT INTO orders (userId, productId, price) VALUES (?,?,?)");
            while (rs.next()) {
                int productId = rs.getInt("productId");
                double price = rs.getDouble("price");

                psInsert.setInt(1, userId);
                psInsert.setInt(2, productId);
                psInsert.setDouble(3, price);
                psInsert.addBatch();
            }
            psInsert.executeBatch();

            // 3. Clear the cart
            PreparedStatement psDelete = conn.prepareStatement("DELETE FROM cart WHERE userId=?");
            psDelete.setInt(1, userId);
            psDelete.executeUpdate();

            conn.commit();
            orderPlaced = true;
        } catch (Exception e) {
            out.println("<p class='text-danger'>Error during checkout: " + e.getMessage() + "</p>");
        }
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #0f0f2b; color: #e3e9ff; font-family: "Inter", sans-serif; padding: 3rem 1rem; }
        .cart-header { text-align: center; font-size: 2rem; margin-bottom: 2rem; color: #6a8cff; }
        .cart-card { background: rgba(31,31,82,0.9); border-radius: 12px; padding: 1rem; text-align: center;
                     box-shadow: 0 10px 30px rgba(0,0,0,0.4); transition: transform 0.2s; height: 100%; }
        .cart-card:hover { transform: translateY(-5px); }
        .cart-card h5 { color: #3be7ff; margin-bottom: 0.5rem; }
        .btn-remove { background: linear-gradient(135deg,#ff6a6a,#ff3b3b); border: none; color: #fff;
                      padding: 0.3rem 0.8rem; border-radius: 6px; text-decoration: none; }
        .btn-remove:hover { opacity: 0.9; }
        .total-card { background: rgba(31,31,82,0.9); border-radius: 12px; padding: 1rem; margin-top: 2rem;
                      font-size: 1.2rem; font-weight: bold; display: flex; justify-content: space-between; align-items: center; }
        .btn-checkout { background: linear-gradient(135deg,#3be7ff,#6a8cff); border: none; color: #fff;
                        padding: 0.5rem 1.2rem; border-radius: 8px; text-decoration: none; font-weight: bold; }
        .btn-checkout:hover { opacity: 0.9; }
        .confirm-box { background: rgba(40,167,69,0.2); border: 2px solid #28a745; border-radius: 12px;
                       padding: 1.5rem; text-align: center; margin-bottom: 2rem; color: #28a745; font-size: 1.3rem; }
    </style>
</head>
<body>
    <h2 class="cart-header">My Cart</h2>
    <div class="container">

        <% if (orderPlaced) { %>
            <div class="confirm-box">✅ Your order has been placed successfully!</div>
        <% } %>

        <div class="row g-4">
        <%
            if (!orderPlaced) {
                try (Connection conn = com.util.DbConnection.getConnection();
                     PreparedStatement ps = conn.prepareStatement(
                         "SELECT c.cartId, p.productName, p.category, p.price " +
                         "FROM cart c JOIN products p ON c.productId = p.productId " +
                         "WHERE c.userId = ?")) {

                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();

                    boolean hasItems = false;
                    double totalPrice = 0;

                    while (rs.next()) {
                        hasItems = true;
                        int cartId = rs.getInt("cartId");
                        String name = rs.getString("productName");
                        String category = rs.getString("category");
                        double price = rs.getDouble("price");
                        totalPrice += price;
        %>
            <div class="col-md-4 col-sm-6">
                <div class="cart-card">
                    <h5><%= name %></h5>
                    <p>Category: <%= category %></p>
                    <p>Price: $<%= String.format("%.2f", price) %></p>
                    <a href="cartlist.jsp?removeId=<%= cartId %>" class="btn-remove">Remove</a>
                </div>
            </div>
        <%
                    }

                    if (!hasItems) {
        %>
            <p class="text-center">Your cart is empty!</p>
        <%
                    } else {
        %>
        </div> <!-- end row -->
        <div class="total-card">
            <span>Total Price: $<%= String.format("%.2f", totalPrice) %></span>
            <a href="cartlist.jsp?checkout=true" class="btn-checkout">Checkout</a>
        </div>
        <%
                    }
                } catch (Exception e) {
                    out.println("<p class='text-danger'>Error loading cart: " + e.getMessage() + "</p>");
                }
            }
        %>

        <div class="text-center mt-3">
            <a href="productlist.jsp" class="btn btn-primary">Back to Products</a>
        </div>
    </div>
</body>
</html>



