<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
  String ctx = request.getContextPath();
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Product Inventory</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap base (for grid/utility) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
  
  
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
    .wrapper {
      max-width: 1100px;
      margin: 4rem auto 6rem;
      padding: 1rem;
    }
    .glass-card {
      background: var(--card-bg);
      border-radius: var(--radius);
      padding: 2rem 2.5rem 2.5rem;
      position: relative;
      backdrop-filter: blur(16px);
      border: 1px solid var(--glass-border);
      box-shadow: 0 60px 100px -30px rgba(31,31,82,.7);
    }
    .header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      flex-wrap: wrap;
      gap: 1rem;
      margin-bottom: 1rem;
    }
    .title {
      font-size: 1.9rem;
      font-weight: 700;
      margin:0;
      color: #f5f9ff;
    }
    .subtitle {
      font-size: 0.95rem;
      margin-top:4px;
      color: #b8c8ff;
    }
    .btn-add {
      padding: .75rem 1.8rem;
      font-weight:600;
      border-radius: 999px;
      border:none;
      background: var(--gradient);
      color:#fff;
      cursor:pointer;
      box-shadow: 0 25px 50px -5px rgba(59,231,255,0.6);
      transition: transform .15s ease;
      white-space: nowrap;
    }
    .btn-add:hover {
      transform: translateY(-1px);
    }
    .table-container {
      margin-top: 1.5rem;
      overflow-x: auto;
    }
    table.inventory {
      width:100%;
      border-collapse: separate;
      border-spacing:0;
      background:#fff;
      border-radius: 12px;
      overflow:hidden;
      font-size: .95rem;
      color:#1f2a44;
      box-shadow: 0 20px 40px -10px rgba(31,31,82,0.4);
    }
    table.inventory thead {
      background: #ffffff;
    }
    table.inventory th {
      padding: 14px 18px;
      text-align: left;
      font-weight: 600;
      border-bottom: 1px solid #edf1f9;
      vertical-align: middle;
    }
    table.inventory tbody td {
      padding: 14px 18px;
      border-bottom: 1px solid #f0f4fa;
      vertical-align: middle;
    }
    table.inventory tbody tr:last-child td {
      border-bottom: none;
    }
    .actions .btn {
      font-size: .75rem;
      padding: .4rem .9rem;
      border-radius: 8px;
      border: 1px solid transparent;
    }
    .btn-edit {
      background: #f5f9ff;
      color: #a0a8b8;
      border: 1px solid #f5f9ff;
      cursor: not-allowed;
      opacity: .6;
    }
    .btn-delete {
      background: transparent;
      color: #e23737;
      border: 1px solid #e23737;
      transition: background .2s, color .2s;
    }
    .btn-delete:hover {
      background: #e23737;
      color: #fff;
    }
    .footer {
      margin-top: 1.5rem;
      font-size: .75rem;
      color: #9fb8ff;
    }
    @media (max-width: 900px) {
      .header { flex-direction: column; align-items: flex-start; }
    }
    
  
    
  </style>
</head>
<body>
  <div class="wrapper">
    <div class="glass-card">
      <div class="header">
        <div>
          <h1 class="title">Product Inventory</h1>
          <div class="subtitle">Manage your products and stock levels</div>
        </div>
        <div>
          <a href="<%= ctx %>/addUser.jsp">
            <button class="btn-add">Add New USER</button>
          </a>
        </div>
      </div>

      <% 
        String message = (String) request.getAttribute("message");
        Boolean success = (Boolean) request.getAttribute("success");
        if (message != null) {
      %>
        <div class="alert mb-3" style="background: rgba(255,255,255,0.07); border:1px solid rgba(59,231,255,0.3); color:#d7e5ff;">
          <%= message %>
        </div>
      <% } %>

      <div class="table-container">
        <table class="inventory">
          <thead>
            <tr>
              <th style="width:40px;">#</th>
              <th>Name</th>
             <th>LastName</th>
              <th>Gender</th>
              <th>email</th>
              <th>password</th>
              <th>Contactnum</th>
              <th>Role</th>
				              
              <th style="min-width:150px;">Actions</th>
            </tr>
          </thead>
          <tbody>
        <%
  try (Connection conn = com.util.DbConnection.getConnection();
       PreparedStatement ps = conn.prepareStatement(
          "SELECT userId, firstName, lastName, gender, email, password, contactNum, role, createdAt, active FROM users WHERE role = 'ADMIN' ORDER BY createdAt DESC");
	       
		  ResultSet rs = ps.executeQuery()) {

    int idx = 1;
    while (rs.next()) {
      int id = rs.getInt("userId");
      String name = rs.getString("firstName");
      String lname = rs.getString("lastName");
      String gender = rs.getString("gender");
      String email = rs.getString("email"); // this is correct
      String pass = rs.getString("password");
      String contactNum = rs.getString("contactNum");
      String role = rs.getString("role");
      Timestamp created = rs.getTimestamp("createdAt");
      int active = rs.getInt("active");
%>
    <tr>
      <td><%= idx++ %></td>
      <td><%= name %></td>  
      <td><%= lname %></td>
      <td><%= gender %></td>
      <td><%= email %></td>
      <td>******</td> <!-- hide actual password -->
      <td><%= contactNum %></td>
      <td><%= role %></td>
      <td><%= active %></td>
      <td class="actions">
        <form action="<%= ctx %>/deleteUserservlet" method="post" style="display:inline" onsubmit="return confirm('Delete this user?');">
          <input type="hidden" name="userId" value="<%= id %>"/>
          <button type="submit" class="btn btn-delete">Delete</button>
        </form>
      </td>
    </tr>
<%
    }
  } catch (Exception e) {
    out.println("<tr><td colspan='10' class='text-danger'>Error loading users: " + e.getMessage() + "</td></tr>");
  }
%>
        
          </tbody>
        </table>
      </div>
      <div class="footer">© 2025 Inventory Management</div>
    </div>
  </div>
</body>
</html>
