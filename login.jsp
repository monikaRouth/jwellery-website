<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Apna Jewellery</title>
    <link rel="stylesheet" href="index.css">

    <style>
        .login-box {
            background-color: rgba(0, 0, 0, 0.6); /* Transparent black box */
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.7);
        }
    </style>
</head>
<body>

    <!-- Transparent Navigation Bar -->
    <nav class="navbar">
        <img src="logo.png" alt="Logo" class="logo">
        <span class="site-name">APNA JEWELLERY</span>

        <div class="nav-links">
            <a href="index.html">Home</a>
            <a href="contact.jsp">Contact Us</a>
            <a href="review.jsp">Review</a>
        </div>
    </nav>

    <!-- Login Form Section -->
    <div class="content login-container">
        <div class="login-box">
            <form action="loginAction.jsp" method="post" class="login-form">
                <h2 style="text-align:center; margin-bottom: 20px;">Login</h2>

                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>

                <button type="submit">Login</button>

                <div style="margin-top: 15px; text-align: center;">
                    New user? <a href="signup.jsp" style="color: #ffcc00; text-decoration: none;">Sign up</a>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <span>&copy; 2025 Apna Jewellery. All Rights Reserved.</span>
    </footer>

</body>
</html>
