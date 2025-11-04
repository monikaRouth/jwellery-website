<%-- 
    Document   : Hoops
    Created on : 22 Sept 2025, 10:10:53 am
    Author     : moni2
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apna Jewellery - Hoops Collection</title>
    <link rel="stylesheet" href="index.css">
    <style>
        body {
            overflow-y: auto !important;
            font-family: Arial, sans-serif;
            color: #333; /* Global text color - dark gray */
            background-color: #fff;
        }

        .content {
            padding-top: 100px;
            padding-bottom: 20px;
            text-align: center;
            color: #000; /* Black for headings */
        }

        .content h1 {
            font-size: 36px;
            color: #000;
        }

        .content p {
            font-size: 18px;
            color: #333;
        }

        .image-gallery {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding-bottom: 100px;
        }

        .image-box {
            width: 300px;
            margin: 20px;
            padding: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            text-align: center;
            background-color: #f9f9f9;
            color: #333;
        }

        .image-box h3 {
            font-size: 20px;
            margin: 10px 0;
            color: #000;
        }

        .image-box p {
            margin: 5px 0;
            font-size: 14px;
            color: #333;
        }

        .image-box img {
            width: 100%;
            height: auto;
            border-radius: 4px;
        }

        .btn {
            padding: 8px 14px;
            font-size: 14px;
            margin-top: 10px;
            margin-right: 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .add-to-cart {
            background-color: #ff9800;
            color: white;
        }

        .buy-now {
            background-color: #4CAF50;
            color: white;
        }

        .footer {
            text-align: center;
            padding: 20px;
            background-color: #222;
            color: white;
            position: relative;
        }

        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(255, 255, 255, 0.95);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 40px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        .logo {
            height: 50px;
        }

        .site-name {
            font-size: 24px;
            font-weight: bold;
            color: #000; /* Black for brand name */
        }

        .nav-links a {
            margin-left: 20px;
            text-decoration: none;
            color: #333;
            font-weight: 500;
        }
    </style>
</head>
<body>

<!-- Transparent Navigation Bar -->
<nav class="navbar">
    <img src="logo.png" alt="Logo" class="logo">
    <span class="site-name">APNA JEWELLERY</span>

    <div class="nav-links">
        <a href="login.jsp">Login</a>
        <a href="contact.jsp">Contact Us</a>
        <a href="review.jsp">Review</a>
    </div>
</nav>

<!-- Welcome Section -->
<div class="content">
    <h1>Hoops Collection</h1>
    <p>Stylish & Trendy Hoop Earrings</p>
</div>

<!-- Image Gallery -->
<div class="image-gallery">
<%
    // DB connection setup
    String dbURL = "jdbc:mysql://localhost:3306/jewellery";
    String dbUser = "root";
    String dbPass = "moni123";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
        String sql = "SELECT * FROM earrings WHERE category = 'Hoops'";
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            String name = rs.getString("name");
            String material = rs.getString("material");
            String color = rs.getString("color");
            double price = rs.getDouble("price");
            boolean inStock = rs.getBoolean("in_stock");
            String description = rs.getString("description");

            // Image file path
            String imagePath = "earrings/" + name.replaceAll(" ", "%20") + ".jpg";
%>
    <div class="image-box">
        <img src="<%= imagePath %>" alt="<%= name %>">
        <h3><%= name %></h3>
        <p><strong>Material:</strong> <%= material %></p>
        <p><strong>Color:</strong> <%= color %></p>
        <p><strong>Price:</strong> ₹<%= price %></p>
        <p><strong>In Stock:</strong> <%= inStock ? "Yes" : "No" %></p>
        <p><%= description %></p>

        <!-- Add to Cart Button -->
        <form action="addToCart.jsp" method="post" style="display:inline-block;">
            <input type="hidden" name="productName" value="<%= name %>">
            <input type="hidden" name="price" value="<%= price %>">
            <button type="submit" class="btn add-to-cart">Add to Cart</button>
        </form>

        <!-- Buy Now Button -->
        <form action="buyNow.jsp" method="post" style="display:inline-block;">
            <input type="hidden" name="productName" value="<%= name %>">
            <input type="hidden" name="price" value="<%= price %>">
            <button type="submit" class="btn buy-now">Buy Now</button>
        </form>
    </div>
<%
        }
        conn.close();
    } catch (Exception e) {
%>
    <p style="color: red;">Error: <%= e.getMessage() %></p>
<%
    }
%>
</div>

<!-- Footer -->
<footer class="footer">
    <span>&copy; 2025 Apna Jewellery. All Rights Reserved.</span>
</footer>

</body>
</html>
