<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - InternHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">Home</a>
        <a href="login.jsp" class="btn-nav">Login</a>
    </div>
</nav>

<div class="form-container" style="margin-top:40px;max-width:540px;">
    <h2>&#128221; Create Account</h2>

    <% String error = (String) request.getAttribute("error");
       if (error != null) { %><div class="alert alert-error"><%= error %></div><% } %>

    <form action="RegisterServlet" method="post">
        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="Enter your full name" required>
        </div>
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="Enter your email" required>
        </div>
        <div class="form-group">
            <label>Phone Number</label>
            <input type="tel" name="phone" placeholder="Enter your phone number">
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="Create a password" required>
        </div>
        <div class="form-group">
            <label>Register As</label>
            <select name="role" required>
                <option value="">-- Select Role --</option>
                <option value="student">Student (Looking for Internship)</option>
                <option value="company">Company (Post Internships)</option>
            </select>
        </div>
        <button type="submit" class="form-submit">Create Account</button>
    </form>

    <div class="form-link">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
