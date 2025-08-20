<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
  String ctx = request.getContextPath();
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Address List</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    /* --- SAME STYLE AS BEFORE --- */
    :root {
      --dark-bg: #0f0f2b;
      --card-bg: rgba(31, 31, 82, 0.9);
      --glass-border: rgba(255,255,255,0.08);
      --radius: 16px;
      --gradient: linear-gradient(135deg,#6a8cff,#3be7ff);
      --text-light: #e3e9ff;
      font-family: "Inter", system-ui,-apple-system,BlinkMacSystemFont,sans-serif;
    }
    * { box-sizing:border-box; }
    body {
      margin:0;
      min-height:100vh;
      background: radial-gradient(circle at 25% 30%, #1f1f52 0%, #0f092f 80%);
      color: #c8d0ff;
    }
    .wrapper { max-width: 1100px; margin: 4rem auto 6rem; padding: 1rem; }
    .glass-card {
      background: var(--card-bg);
      border-radius: var(--radius);
      padding: 2rem 2.5rem 2.5rem;
      backdrop-filter: blur(16px);
      border: 1px solid var(--glass-border);
      box-shadow: 0 60px 100px -30px rgba(31,31,82,.7);
    }
    .header { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 1rem; margin-bottom: 1rem; }
    .title { font-size: 1.9rem; font-weight: 700; margin:0; color: #f5f9ff; }
    .subtitle { font-size: 0.95rem; color: #b8c8ff; }
    .btn-add {
      padding: .75rem 1.8rem; font-weight:600; border-radius: 999px; border:none;
      background: var(--gradient); color:#fff; cursor:pointer;
      box-shadow: 0 25px 50px -5px rgba(59,231,255,0.6); transition: transform .15s ease;
    }
    .btn-add:hover { transform: translateY(-1px); }
    .table-container { margin-top: 1.5rem; overflow-x: auto; }
    table.inventory {
      width:100%; border-collapse: separate; border-spacing:0; background:#fff;
      border-radius: 12px; font-size: .95rem; color:#1f2a44;
      box-shadow: 0 20px 40px -10px rgba(31,31,82,0.4);
    }
    table.inventory th, table.inventory td {
      padding: 14px 18px; border-bottom: 1px solid #edf1f9;
    }
    table.inventory thead { background: #ffffff; }
    table.inventory tbody tr:last-child td { border-bottom: none; }
    .btn-delete {
      background: transparent; color: #e23737; border: 1px solid #e23737;
      padding: .4rem .9rem; font-size: .75rem; border-radius: 8px;
    }
    .btn-delete:hover { background: #e23737; color: #fff; }
  </style>
</head>
<body>
  <div class="wrapper">
    <div class="glass-card">
      <div class="header">
        <div>
          <h1 class="title">Address List</h1>
          <div class="subtitle">Manage all saved addresses</div>
        </div>
        <div>
          <a href="<%= ctx %>/newaddress.jsp">
            <button class="btn-add">New Address</button>
          </a>
        </div>
      </div>

      <div class="table-container">
        <table class="inventory">
          <thead>
            <tr>
              <th>#</th>
              <th>Address Line</th>
              <th>Landmark</th>
              <th>City</th>
              <th>State</th>
              <th>Pincode</th>
              <th>Label</th>
              <th>Default</th>
              <th>User ID</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody>
<%
  try (Connection conn = com.util.DbConnection.getConnection();
       PreparedStatement ps = conn.prepareStatement(
          "SELECT addressId, addressLine, landmark, city, state, pincode, label, isDefault, userId FROM address ORDER BY addressId DESC");
       ResultSet rs = ps.executeQuery()) {

    int idx = 1;
    while (rs.next()) {
%>
    <tr>
      <td><%= idx++ %></td>
      <td><%= rs.getString("addressLine") %></td>
      <td><%= rs.getString("landmark") %></td>
      <td><%= rs.getString("city") %></td>
      <td><%= rs.getString("state") %></td>
      <td><%= rs.getString("pincode") %></td>
      <td><%= rs.getString("label") != null ? rs.getString("label") : "-" %></td>
      <td><%= rs.getInt("isDefault") == 1 ? "Yes" : "No" %></td>
      <td><%= rs.getInt("userId") %></td>
      <td>
       
      </td>
    </tr>
<%
    }
  } catch (Exception e) {
    out.println("<tr><td colspan='10' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
  }
%>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</body>
</html>
