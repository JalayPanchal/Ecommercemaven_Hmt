
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>New Address</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f0f8ff;
        }
        .container {
            margin-top: 40px;
            max-width: 600px;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 50, 0.3);
        }
        .btn-primary {
            background-color: #003366;
            border: none;
        }
        .btn-primary:hover {
            background-color: #00509e;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 class="text-center mb-4">Add New Address</h2>
    <form action="newadresscontroller" method="post">
        <div class="form-group">
            <label for="addressLine">Address Line</label>
            <input type="textarea" class="form-control" id="addressLine" name="addressLine" required>
        </div>
        <div class="form-group">
            <label for="landmark">Landmark</label>
            <input type="text" class="form-control" id="landmark" name="landmark">
        </div>
        <div class="form-group">
            <label for="city">City</label>
            <input type="text" class="form-control" id="city" name="city" required>
        </div>
        <div class="form-group">
            <label for="state">State</label>
            <input type="text" class="form-control" id="state" name="state" required>
        </div>
        <div class="form-group">
            <label for="pincode">Pincode</label>
            <input type="text" class="form-control" id="pincode" name="pincode" required>
        </div>
        <div class="form-group">
            <label for="lable">Label (e.g., Home, Work)</label>
            <input type="text" class="form-control" id="lable" name="lable">
        </div>
        <div class="form-group form-check">
            <input type="checkbox" class="form-check-input" id="default" name="default">
            <label class="form-check-label" for="default">Set as default address</label>
        </div>
        <button type="submit" class="btn btn-primary btn-block">Save Address</button>
    </form>
    
  
    
    
</div>
</body>
</html>