<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>Signup - Apna Jewellery</title>
    <style>
        /* Body Background and font */
        body {
            margin: 0;
            padding: 0;
            background-image: url('back.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
            color: white;
            overflow: auto; /* Allow scrolling */
        }

        /* Navbar */
        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 60px;
            background-color: rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            padding: 0 20px;
            z-index: 1000;
        }
        .logo {
            height: 40px;
            width: auto;
        }
        .site-name {
            margin-left: 15px;
            font-size: 24px;
            font-weight: bold;
            color: white;
            letter-spacing: 1px;
            font-family: "Brush Script MT", cursive, sans-serif;
        }
        .nav-links {
            margin-left: auto;
            display: flex;
            gap: 20px;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            padding: 8px 12px;
            border-radius: 4px;
            transition: background-color 0.3s;
        }
        .nav-links a:hover {
            background-color: rgba(255, 255, 255, 0.2);
        }

        /* Content */
        .content {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding-top: 100px;  /* space for navbar */
            padding-bottom: 100px; /* space for footer */
            text-align: center;
            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.7);
            min-height: 100vh;
        }

        /* Transparent black box for form */
        .login-box {
            background-color: rgba(0, 0, 0, 0.6);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.8);
            width: 320px;
            margin: 0 auto;
        }

        /* Form styling */
        .login-form {
            display: flex;
            flex-direction: column;
        }
        .login-form h2 {
            margin-bottom: 20px;
            font-weight: bold;
        }
        .login-form label {
            color: white;
            font-weight: bold;
            margin-top: 10px;
            margin-bottom: 5px;
            text-align: left;
        }
        .login-form input {
            padding: 10px;
            border: none;
            border-radius: 5px;
            margin-bottom: 15px;
            font-size: 14px;
        }
        .login-form button {
            padding: 10px;
            background-color: white;
            color: black;
            font-weight: bold;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .login-form button:hover {
            background-color: #ddd;
        }
        .signup-link {
            margin-top: 15px;
            color: white;
        }
        .signup-link a {
            color: #ddd;
            text-decoration: underline;
        }

        /* Footer */
        .footer {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 60px;
            background-color: rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-family: "Brush Script MT", cursive, sans-serif;
            font-size: 18px;
            z-index: 1000;
            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.7);
        }
    </style>
</head>
<body>

<%
    String message = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String pincodeStr = request.getParameter("pincode");
        String contactStr = request.getParameter("contact");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!password.equals(confirmPassword)) {
            message = "❌ Passwords do not match.";
        } else {
            try {
                long pincode = Long.parseLong(pincodeStr);
                long contact = Long.parseLong(contactStr);

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/jewellery", "root", "moni123");

                PreparedStatement checkStmt = con.prepareStatement("SELECT email FROM signup WHERE email = ?");
                checkStmt.setString(1, email);
                ResultSet rs = checkStmt.executeQuery();

                if (rs.next()) {
                    message = "❌ This email is already registered.";
                } else {
                    PreparedStatement ps = con.prepareStatement(
                        "INSERT INTO signup (name, email, address, city, pincode, contact, password) VALUES (?, ?, ?, ?, ?, ?, ?)");
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, address);
                    ps.setString(4, city);
                    ps.setLong(5, pincode);
                    ps.setLong(6, contact);
                    ps.setString(7, password);

                    int rows = ps.executeUpdate();
                    if (rows > 0) {
                        // Redirect to login.jsp after successful registration
                        response.sendRedirect("login.jsp");
                        return; // Important: stop further execution
                    } else {
                        message = "❌ Registration failed. Please try again.";
                    }

                    ps.close();
                }
                rs.close();
                checkStmt.close();
                con.close();

            } catch (Exception e) {
                message = "❌ Error: " + e.getMessage();
            }
        }
    }
%>

<nav class="navbar">
    <img src="logo.png" alt="Logo" class="logo" />
    <span class="site-name">APNA JEWELLERY</span>

    <div class="nav-links">
        <a href="index.html">Home</a>
        <a href="contact.jsp">Contact Us</a>
        <a href="review.jsp">Review</a>
        <a href="login.jsp">Login</a>
    </div>
</nav>

<div class="content login-container">
    <div class="login-box">
        <form method="post" class="login-form">
            <h2>Sign Up</h2>

            <% if (!message.isEmpty()) { %>
                <p style="color: yellow; font-weight: bold; text-align: center;"><%= message %></p>
            <% } %>

            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" maxlength="30" required />

            <label for="email">Email</label>
            <input type="email" id="email" name="email" maxlength="30" required />

            <label for="address">Address</label>
            <input type="text" id="address" name="address" maxlength="100" required />

            <label for="city">City</label>
            <input type="text" id="city" name="city" maxlength="30" required />

            <label for="pincode">Pincode</label>
            <input type="number" id="pincode" name="pincode" required />

            <label for="contact">Contact Number</label>
            <input type="number" id="contact" name="contact" required />

            <label for="password">Password</label>
            <input type="password" id="password" name="password" maxlength="20" required />

            <label for="confirmPassword">Confirm Password</label>
            <input type="password" id="confirmPassword" name="confirmPassword" maxlength="20" required />

            <button type="submit">Register</button>

            <div class="signup-link">
                Already have an account? <a href="login.jsp">Login</a>
            </div>
        </form>
    </div>
</div>

<footer class="footer">
    <span>&copy; 2025 Apna Jewellery. All Rights Reserved.</span>
</footer>

</body>
</html>
