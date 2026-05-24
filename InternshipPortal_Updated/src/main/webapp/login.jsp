<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - InternHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">Home</a>
        <a href="register.jsp" class="btn-nav">Register</a>
    </div>
</nav>

<div class="form-container" style="margin-top:60px;">
    <h2>&#128274; Login to InternHub</h2>

    <% String error   = (String) request.getAttribute("error");
       String success = (String) request.getAttribute("success");
       if (error   != null) { %><div class="alert alert-error"><%= error %></div><% }
       if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>

    <form action="LoginServlet" method="post">
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter your password" required>
        </div>
        <button type="submit" class="form-submit">Login</button>
    </form>

    <div class="form-link">
        Don't have an account? <a href="register.jsp">Register here</a>
    </div>

    <div style="margin-top:20px;padding:14px;background:#f5f7ff;border-radius:8px;font-size:13px;">
        <strong>Demo Credentials:</strong><br>
        &#128100; Student: rahul@gmail.com / student123<br>
        &#127970; Company: hr@techcorp.com / company123<br>
        &#128737; Admin: admin@internportal.com / admin123
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
