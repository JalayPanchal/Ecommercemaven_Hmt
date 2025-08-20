<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Signup</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body, html {
            height: 100%;
            margin: 0;
            background: linear-gradient(120deg, #74ebd5, #9face6);
        }

        .signup-container {
            max-width: 450px;
            width: 100%;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
        }

        .form-title {
            font-weight: 700;
            text-align: center;
            margin-bottom: 25px;
        }

        .btn-custom {
            background-color: #74ebd5;
            border: none;
        }

        .btn-custom:hover {
            background-color: #66dad2;
        }

        .text-danger {
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

<div class="d-flex justify-content-center align-items-center" style="min-height: 100vh;">
    <div class="signup-container">
        <h2 class="form-title">Create an Account</h2>
        <form action="SignupController" method="post">
            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input type="text" class="form-control" id="username" name="username" value="${username}" placeholder="Enter username">
                <div class="text-danger">${FirstNameError}</div>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" class="form-control" id="email" name="email" value="${email}" placeholder="Enter email">
                <div class="text-danger">${EmailError}</div>
            </div>

            <div class="mb-3">
                <label for="contactNumber" class="form-label">Contact Number</label>
                <input type="text" class="form-control" id="contactNumber" name="contactNumber" value="${contactNumber}" placeholder="Enter contact number">
                <div class="text-danger">${ContactNumberError}</div>
            </div>

            <div class="mb-3">
                <label for="gender" class="form-label">Gender</label>
                <select class="form-select" id="gender" name="gender">
                    <option selected disabled>Select gender</option>
                    <option value="Male" <c:if test="${gender == 'Male'}">selected</c:if>>Male</option>
                    <option value="Female" <c:if test="${gender == 'Female'}">selected</c:if>>Female</option>
                    <option value="Other" <c:if test="${gender == 'Other'}">selected</c:if>>Other</option>
                </select>
                <div class="text-danger">${GenderError}</div>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" placeholder="Enter password">
                <div class="text-danger">${PasswordError}</div>
            </div>

            <div class="mb-3">
                <label for="confirm-password" class="form-label">Confirm Password</label>
                <input type="password" class="form-control" id="confirm-password" name="confirmPassword" placeholder="Confirm password">
                <div class="text-danger">${ConfirmPasswordError}</div>
            </div>

            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-custom btn-lg">Sign Up</button>
            </div>

            <p class="text-center mt-3">Already have an account? <a href="login.jsp">Login here</a></p>
        </form>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>