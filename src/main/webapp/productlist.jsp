<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    String ctx = request.getContextPath();
%>
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Product List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
    background-color: #0f0f2b;
    color: #e3e9ff;
    font-family: "Inter", sans-serif;
}
.wrapper {
    max-width: 1000px;
    margin: 3rem auto;
}
.title {
    text-align: center;
    font-size: 2rem;
    margin-bottom: 2rem;
    color: #6a8cff;
}
.card {
    background-color: #1f1f52;
    border: none;
    border-radius: 12px;
    transition: transform 0.2s;
}
.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(59, 231, 255, 0.15);
}
.card a {
    color: #3be7ff;
    text-decoration: none;
    font-size: 1.1rem;
    display: block;
    padding: 1rem;
    text-align: center;
}
</style>
</head>
<body>
<div class="wrapper">
    <h1 class="title">Product List</h1>
    <div class="row g-4">
        <%
            try (Connection conn = com.util.DbConnection.getConnection();
                 PreparedStatement ps = conn.prepareStatement(
                     "SELECT productId, productName FROM products ORDER BY createdAt DESC");
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    int id = rs.getInt("productId");
                    String name = rs.getString("productName");
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card h-100">
                <a href="<%= ctx %>/productDetail.jsp?id=<%= id %>"><%= name %></a>
            </div>
        </div>
        <%
                }
            } catch (Exception e) {
                out.println("<div class='text-danger mt-3'>Error loading products: " + e.getMessage() + "</div>");
            }
        %>
    </div>
</div>
</body>
</html>

