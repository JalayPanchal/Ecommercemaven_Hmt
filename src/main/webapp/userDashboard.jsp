<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Address Navigation</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #0a74da, #003366);
        color: white;
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .container {
        background: rgba(255, 255, 255, 0.1);
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        text-align: center;
        width: 300px;
    }
    h1 {
        margin-bottom: 20px;
    }
    a {
        display: block;
        background: #ffffff;
        color: #0a74da;
        text-decoration: none;
        padding: 12px;
        margin: 10px 0;
        border-radius: 8px;
        font-weight: bold;
        transition: all 0.3s ease;
    }
    a:hover {
        background: #0a74da;
        color: white;
        transform: scale(1.05);
    }
</style>
</head>
<body>

<div class="container">
    
    <a href="newaddress.jsp">New Address</a>
    <a href="useradresslist.jsp">List Address</a>
    <a href="productlist.jsp"> list product</a>
    <a href="cartlist.jsp">cart</a>
    
</div>

</body>
</html>
