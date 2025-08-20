<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - EcomPro</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
   <style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    html {
        scroll-behavior: smooth;
    }

    body {
        font-family: 'Plus Jakarta Sans', sans-serif;
        background: linear-gradient(135deg, #00c9ff 0%, #92fe9d 100%);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 30px 20px;
        overflow-x: hidden;
    }

    .login-card {
        background: rgba(255, 255, 255, 0.88);
        backdrop-filter: blur(15px);
        border-radius: 20px;
        box-shadow: 0 12px 48px rgba(0, 0, 0, 0.1);
        max-width: 460px;
        width: 100%;
        overflow: hidden;
    }

    .card-header {
        background: linear-gradient(135deg, #00c9ff 0%, #92fe9d 100%);
        padding: 45px 35px 30px;
        text-align: center;
        border-bottom: 1px solid rgba(255, 255, 255, 0.2);
    }

    .brand-logo {
        width: 64px;
        height: 64px;
        background: rgba(255, 255, 255, 0.3);
        border-radius: 16px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 16px;
    }

    .brand-logo i {
        color: white;
        font-size: 2rem;
    }

    .card-header h1 {
        color: white;
        font-weight: 800;
        font-size: 2rem;
    }

    .card-header p {
        color: rgba(255, 255, 255, 0.9);
        font-size: 1rem;
    }

    .card-body {
        padding: 35px 30px 40px;
    }

    .form-section {
        margin-bottom: 24px;
    }

    .section-title {
        font-size: 1rem;
        font-weight: 700;
        color: #2c3e50;
        margin-bottom: 16px;
    }

    .form-floating {
        margin-bottom: 14px;
    }

    .form-floating .form-control {
        background: rgba(255, 255, 255, 0.8);
        border: 1.5px solid #e0f7fa;
        border-radius: 12px;
        height: 52px;
        font-size: 0.95rem;
        color: #2d3748;
        padding: 14px 18px;
        transition: all 0.3s ease;
    }

    .form-floating .form-control:focus {
        border-color: #00c9ff;
        background: white;
        box-shadow: 0 0 0 3px rgba(0, 201, 255, 0.2);
    }

    .form-floating label {
        color: #607d8b;
        font-weight: 600;
    }

    .password-field {
        position: relative;
        margin-bottom: 16px;
    }

    .password-input {
        background: rgba(255, 255, 255, 0.8);
        border: 1.5px solid #e0f7fa;
        border-radius: 12px;
        padding: 16px 55px 16px 16px;
        height: 52px;
        font-size: 0.95rem;
        color: #2d3748;
        width: 100%;
    }

    .password-input:focus {
        border-color: #00c9ff;
        background: white;
        box-shadow: 0 0 0 3px rgba(0, 201, 255, 0.2);
    }

    .password-label {
        position: absolute;
        left: 18px;
        top: 50%;
        transform: translateY(-50%);
        color: #607d8b;
        background: transparent;
        font-size: 0.85rem;
        transition: all 0.3s ease;
        pointer-events: none;
    }

    .password-input:focus + .password-label,
    .password-input:not(:placeholder-shown) + .password-label {
        top: 0;
        left: 14px;
        font-size: 0.75rem;
        color: #00c9ff;
        background: rgba(255, 255, 255, 0.9);
        padding: 0 6px;
    }

    .forgot-password {
        text-align: right;
        margin-bottom: 20px;
    }

    .forgot-password a {
        color: #00bcd4;
        font-weight: 600;
        font-size: 0.9rem;
        text-decoration: none;
    }

    .forgot-password a:hover {
        color: #0097a7;
        text-decoration: underline;
    }

    .btn-login {
        background: linear-gradient(135deg, #00c9ff 0%, #92fe9d 100%);
        color: white;
        border: none;
        border-radius: 12px;
        padding: 14px;
        width: 100%;
        font-weight: 700;
        font-size: 1rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .btn-login:hover {
        box-shadow: 0 10px 20px rgba(0, 201, 255, 0.25);
        transform: translateY(-1px);
    }

    .signup-link {
        text-align: center;
        padding-top: 20px;
        border-top: 1px solid #dbeafe;
        margin-top: 20px;
    }

    .signup-link a {
        color: #00bcd4;
        font-weight: 700;
        text-decoration: none;
    }

    .signup-link a:hover {
        color: #0097a7;
        text-decoration: underline;
    }

    .form-check-input:checked {
        background-color: #00c9ff;
        border-color: #00c9ff;
    }

    .form-check-label {
        color: #607d8b;
    }

    @media (max-width: 768px) {
        .card-body {
            padding: 25px 20px 30px;
        }

        .card-header {
            padding: 30px 25px;
        }
    }
</style>
   
</head>
<body>
    <div class="login-card">
        <div class="card-header">
            <div class="brand-logo">
                <i class="fas fa-shopping-bag"></i>
            </div>
            <h1>Welcome Back</h1>
            <p>Sign in to your EcomPro account</p>
        </div>
        
        <div class="card-body">
            <form action="LoginPageController" method="post">
                <div class="form-section">
                    <div class="section-title">
                        <i class="fas fa-envelope"></i>
                        Login Credentials
                    </div>
                    
                    <div class="form-floating">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email Address" required>
                        <label for="email">Email Address</label>
                    </div>
                    
                    <div class="password-field">
                        <input type="password" class="password-input" id="password" name="password" placeholder=" " required>
                        <label class="password-label" for="password">Password</label>
             
                       
                    </div>
                    
                    <div class="forgot-password">
                        <a href="ForgotPassword.jsp">Forgot Password?</a>
                    </div>
                </div>
                
                <div class="form-check">
                    <input type="checkbox" class="form-check-input" id="remember" name="remember">
                    <label class="form-check-label" for="remember">
                        Remember me
                    </label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-login">
                    <i class="fas fa-sign-in-alt me-2"></i>Sign In
                </button>
            </form>
            
            <div class="signup-link">
                Don't have an account? <a href="SignupPage.jsp">Create Account</a>
            </div>
        </div>
    </div>
   
</body>
</html>