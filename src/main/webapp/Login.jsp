
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Staff Login</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #e8f0ff, #f5f7ff);
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Segoe UI', sans-serif;
    }

    .login-container {
        width: 90%;
        max-width: 1000px;
        min-height: 550px;
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 15px 45px rgba(0, 0, 0, 0.12);
    }

    .image-section {
        background: #eaf0ff;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 25px;
    }

    .image-section img {
        width: 100%;
        height: 500px;
        object-fit: cover;
        border-radius: 15px;
    }

    .form-section {
        display: flex;
        flex-direction: column;
        justify-content: center;
        padding: 55px;
    }

    .form-section h1 {
        color: #172554;
        font-size: 32px;
        font-weight: 700;
        margin-bottom: 10px;
    }

    .subtitle {
        color: #777;
        margin-bottom: 35px;
        font-size: 14px;
    }

    .form-label {
        color: #334155;
        font-weight: 600;
        font-size: 14px;
    }

    .form-control {
        padding: 13px 15px;
        border: 1px solid #dce3ee;
        border-radius: 10px;
        margin-bottom: 20px;
        font-size: 14px;
    }

    .form-control:focus {
        border-color: #4169e1;
        box-shadow: 0 0 0 3px rgba(65, 105, 225, 0.12);
    }

    .login-btn {
        width: 100%;
        padding: 13px;
        background: linear-gradient(135deg, #1e40af, #4169e1);
        color: white;
        border: none;
        border-radius: 10px;
        font-weight: 600;
        font-size: 16px;
        margin-top: 10px;
        transition: 0.3s;
    }

    .login-btn:hover {
        background: #172554;
        transform: translateY(-2px);
    }

    .signup-text {
        text-align: center;
        margin-top: 25px;
        color: #64748b;
        font-size: 14px;
    }

    .signup-text a {
        color: #1e40af;
        text-decoration: none;
        font-weight: 600;
    }

    .signup-text a:hover {
        text-decoration: underline;
    }

    @media(max-width: 768px) {
        .login-container {
            margin: 25px 0;
        }

        .image-section {
            display: none;
        }

        .form-section {
            padding: 35px 25px;
        }
    }
</style>

</head>
<body>

<div class="container login-container">
    <div class="row h-100">

        <!-- Image Section -->
        <div class="col-md-6 image-section">
            <img src="img/girl-img.jpg" alt="Staff Login">
        </div>

        <!-- Login Form Section -->
        <div class="col-md-6 form-section">

            <h1>Welcome Back!</h1>
            <p class="subtitle">Login to access your staff account.</p>

            <form method="post" action="Login">

                <label class="form-label">Staff ID</label>
                <input type="text"
                       class="form-control"
                       placeholder="Enter your staff ID"
                       name="id"
                       required>

                <label class="form-label">Password</label>
                <input type="password"
                       class="form-control"
                       placeholder="Enter your password"
                       name="password"
                       required>

                <button type="submit" class="login-btn">
                    Login
                </button>

            </form>

            <p class="signup-text">
                Don't have an account?
                <a href="AdminRegister.jsp">Sign Up</a>
            </p>

        </div>
    </div>
</div>

</body>
</html>
