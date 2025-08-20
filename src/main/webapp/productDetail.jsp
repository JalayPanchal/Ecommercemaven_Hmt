<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String idParam = request.getParameter("id"); // read product ID from URL
    int productId = 0;
    String name = "", category = "";
    double price = 0.0;
    int quantity = 0;

    if (idParam != null) {
        productId = Integer.parseInt(idParam);
        try (Connection conn = com.util.DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(
                 "SELECT * FROM products WHERE productId = ?")) {
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("productName");
                category = rs.getString("category");
                price = rs.getDouble("price");
                quantity = rs.getInt("quantity");
            }
        } catch (Exception e) {
            out.println("<div class='text-danger'>Error: " + e.getMessage() + "</div>");
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root {
            --dark-bg: #0f0f2b;
            --card-bg: rgba(31, 31, 82, 0.9);
            --glass-border: rgba(255,255,255,0.08);
            --radius: 16px;
            --gradient: linear-gradient(135deg,#6a8cff,#3be7ff);
            --text-light: #e3e9ff;
        }
        body {
            margin: 0;
            background: radial-gradient(circle at 25% 30%, #1f1f52 0%, #0f092f 80%);
            color: var(--text-light);
            font-family: "Inter", sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .card {
            background: var(--card-bg);
            border: 1px solid var(--glass-border);
            border-radius: var(--radius);
            backdrop-filter: blur(16px);
            box-shadow: 0 30px 60px rgba(0,0,0,0.4);
            padding: 2rem;
            max-width: 500px;
            width: 100%;
        }
        .card h2 {
            text-align: center;
            margin-bottom: 2rem;
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .product-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
        }
        .product-label {
            font-weight: 600;
            color: #b8c8ff;
        }
        .product-value {
            color: #e3e9ff;
        }
        .btn-back {
            display: block;
            margin: 2rem auto 0;
            background: var(--gradient);
            border: none;
            color: #fff;
            padding: 0.6rem 1.2rem;
            border-radius: 8px;
            text-align: center;
            text-decoration: none;
        }
        .btn-back:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Product Details</h2>
    <div class="product-row">
        <div class="product-label">Product ID:</div>
        <div class="product-value"><%= productId %></div>
    </div>
    <div class="product-row">
        <div class="product-label">Name:</div>
        <div class="product-value"><%= name %></div>
    </div>
    <div class="product-row">
        <div class="product-label">Category:</div>
        <div class="product-value"><%= category %></div>
    </div>
    <div class="product-row">
        <div class="product-label">Price:</div>
        <div class="product-value">$<%= price %></div>
    </div>
    <div class="product-row">
        <div class="product-label">Quantity:</div>
        <div class="product-value"><%= quantity %></div>
    </div>

  <a href="cartservlet?productId=<%= productId %>" class="btn-back">add to cart</a>
<a href="productList.jsp" class="btn-back">Back to Products</a>
   
   
</div>
</body>
</html>


