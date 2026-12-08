
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Staff Registration</title>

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
        padding: 25px 0;
    }

    .register-container {
        width: 90%;
        max-width: 1000px;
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
        height: 550px;
        object-fit: cover;
        border-radius: 15px;
    }

    .form-section {
        display: flex;
        flex-direction: column;
        justify-content: center;
        padding: 45px 55px;
    }

    .form-section h1 {
        color: #172554;
        font-size: 30px;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .subtitle {
        color: #777;
        font-size: 14px;
        margin-bottom: 25px;
    }

    .form-label {
        color: #334155;
        font-size: 14px;
        font-weight: 600;
        margin-bottom: 7px;
    }

    .form-control {
        padding: 12px 15px;
        border: 1px solid #dce3ee;
        border-radius: 10px;
        margin-bottom: 17px;
        font-size: 14px;
    }

    .form-control:focus {
        border-color: #4169e1;
        box-shadow: 0 0 0 3px rgba(65, 105, 225, 0.12);
    }

    .register-btn {
        width: 100%;
        padding: 13px;
        background: linear-gradient(135deg, #1e40af, #4169e1);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        font-weight: 600;
        margin-top: 8px;
        transition: 0.3s;
    }

    .register-btn:hover {
        background: #172554;
        transform: translateY(-2px);
    }

    .signin-text {
        text-align: center;
        margin-top: 22px;
        color: #64748b;
        font-size: 14px;
    }

    .signin-text a {
        color: #1e40af;
        font-weight: 600;
        text-decoration: none;
    }

    .signin-text a:hover {
        text-decoration: underline;
    }

    @media(max-width: 768px) {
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

<div class="container register-container">

    <div class="row">

        <!-- Image Section -->
        <div class="col-md-6 image-section">
            <img src="../img/girl-img.jpg" alt="Staff Registration">
        </div>

        <!-- Registration Form -->
        <div class="col-md-6 form-section">

            <h1>Create Account</h1>
            <p class="subtitle">Register your staff account to get started.</p>

            <form method="post" action="AdminRegister">

                <label class="form-label">Staff ID</label>
                <input type="text"
                       class="form-control"
                       placeholder="Enter your staff ID"
                       name="id"
                       required>

                <label class="form-label">Full Name</label>
                <input type="text"
                       class="form-control"
                       placeholder="Enter your full name"
                       name="name"
                       required>

                <label class="form-label">Staff Role</label>
                <input type="text"
                       class="form-control"
                       placeholder="Enter your role"
                       name="role"
                       required>

                <label class="form-label">Password</label>
                <input type="password"
                       class="form-control"
                       placeholder="Create your password"
                       name="password"
                       required>

                <button type="submit" class="register-btn">
                    Register
                </button>

            </form>

            <p class="signin-text">
                Already have an account?
                <a href="Login.jsp">Sign In</a>
            </p>

        </div>
    </div>
</div>

</body>
</html>
