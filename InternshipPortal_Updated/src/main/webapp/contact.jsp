<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Contact - InternHub</title>
<link rel="stylesheet" href="css/style.css"></head>
<body>
<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">Home</a>
        <a href="about.jsp">About</a>
        <% if (session.getAttribute("userRole") == null) { %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="btn-nav">Register</a>
        <% } else { %>
            <a href="LogoutServlet" class="btn-nav">Logout</a>
        <% } %>
    </div>
</nav>

<div class="form-container" style="margin-top:50px;max-width:550px;">
    <h2>&#128222; Contact Us</h2>
    <p style="text-align:center;color:#666;margin-bottom:20px;font-size:14px;">Have questions? We're here to help!</p>

    <% String sent = request.getParameter("sent"); %>
    <% if ("true".equals(sent)) { %>
        <div class="alert alert-success">&#10003; Your message has been sent! We'll get back to you soon.</div>
    <% } %>

    <form action="ContactServlet" method="post">
        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="name" placeholder="Your name" required>
        </div>
        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" placeholder="Your email" required>
        </div>
        <div class="form-group">
            <label>Message</label>
            <textarea name="message" rows="5" placeholder="Type your message here..." required></textarea>
        </div>
        <button type="submit" class="form-submit">Send Message</button>
    </form>

    <div style="margin-top:25px;padding:15px;background:#f5f7ff;border-radius:8px;font-size:13px;color:#555;">
        <p>&#128205; Sangli, Maharashtra, India</p>
        <p>&#128231; support@internhub.in</p>
        <p>&#128222; +91 9876543210</p>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
