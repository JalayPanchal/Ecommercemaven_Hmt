<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
  String ctx = request.getContextPath();
  String idStr = request.getParameter("productId");
  if (idStr == null) {
    response.sendRedirect(ctx + "/productList.jsp");
    return;
  }

  int productId;
  try {
    productId = Integer.parseInt(idStr);
  } catch (NumberFormatException ex) {
    response.sendRedirect(ctx + "/productList.jsp");
    return;
  }

  String productName = "";
  String category = "";
  double price = 0;
  int quantity = 0;

  try (Connection conn = com.util.DbConnection.getConnection();
       PreparedStatement ps = conn.prepareStatement(
           "SELECT productName, category, price, quantity FROM products WHERE productId = ?")) {
    ps.setInt(1, productId);
    try (ResultSet rs = ps.executeQuery()) {
      if (rs.next()) {
        productName = rs.getString("productName");
        category = rs.getString("category");
        price = rs.getDouble("price");
        quantity = rs.getInt("quantity");
      } else {
        response.sendRedirect(ctx + "/productList.jsp");
        return;
      }
    }
  } catch (Exception e) {
    e.printStackTrace();
    response.sendRedirect(ctx + "/productList.jsp");
    return;
  }
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Edit Product</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <div class="container py-5">
    <h2>Edit Product</h2>

    <form action="<%= ctx %>/updateProductServlet" method="post" class="mt-4">
      <input type="hidden" name="productId" value="<%= productId %>"/>

      <div class="mb-3">
        <label class="form-label">Product Name</label>
        <input name="productName" required class="form-control" value="<%= productName %>"/>
      </div>

      <div class="mb-3">
        <label class="form-label">Category</label>
        <input name="category" required class="form-control" value="<%= category %>"/>
      </div>

      <div class="row g-3">
        <div class="col-md-6">
          <label class="form-label">Price</label>
          <input name="price" type="number" step="0.01" min="0" required class="form-control" value="<%= price %>"/>
        </div>
        <div class="col-md-6">
          <label class="form-label">Quantity</label>
          <input name="quantity" type="number" min="0" required class="form-control" value="<%= quantity %>"/>
        </div>
      </div>

      <div class="mt-4">
        <button type="submit" class="btn btn-primary">Save Changes</button>
        <a href="<%= ctx %>/productList.jsp" class="btn btn-secondary ms-2">Cancel</a>
      </div>
    </form>
  </div>
</body>
</html>
