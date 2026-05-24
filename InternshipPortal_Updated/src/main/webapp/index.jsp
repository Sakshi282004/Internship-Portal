<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.InternshipDAO, com.internship.model.Internship, java.util.List" %>
<%
    String keyword = request.getParameter("search");
    InternshipDAO dao = new InternshipDAO();
    List<Internship> internships = (keyword != null && !keyword.trim().isEmpty())
            ? dao.searchInternships(keyword.trim())
            : dao.getAllOpenInternships();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>InternHub - Online Internship Portal</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">Home</a>
        <a href="about.jsp">About</a>
        <a href="contact.jsp">Contact</a>
        <%
            Object user = session.getAttribute("userRole");
            if (user == null) {
        %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="btn-nav">Register</a>
        <% } else { %>
            <%
                String role = (String) session.getAttribute("userRole");
                if ("admin".equals(role)) { %>
                    <a href="admin/dashboard.jsp">Dashboard</a>
            <% } else if ("company".equals(role)) { %>
                    <a href="company/dashboard.jsp">Dashboard</a>
            <% } else { %>
                    <a href="student/dashboard.jsp">Dashboard</a>
            <% } %>
            <a href="LogoutServlet" class="btn-nav">Logout</a>
        <% } %>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <h1>Find Your Dream <span>Internship</span></h1>
    <p>Explore hundreds of internship opportunities from top companies across India</p>
    <form class="hero-search" action="index.jsp" method="get">
        <input type="text" name="search" placeholder="Search by role, skill, or location..."
               value="<%= keyword != null ? keyword : "" %>">
        <button type="submit">&#128269; Search</button>
    </form>
</section>

<!-- STATS -->
<div class="stats-bar">
    <div class="stat-item">
        <div class="num"><%= internships.size() %>+</div>
        <div class="lbl">Open Internships</div>
    </div>
    <div class="stat-item">
        <div class="num">50+</div>
        <div class="lbl">Partner Companies</div>
    </div>
    <div class="stat-item">
        <div class="num">1000+</div>
        <div class="lbl">Students Placed</div>
    </div>
</div>

<!-- INTERNSHIP LISTINGS -->
<div class="container">
    <% if (keyword != null && !keyword.trim().isEmpty()) { %>
        <p class="alert alert-info">Showing results for: "<strong><%= keyword %></strong>" &nbsp;
            <a href="index.jsp">Clear Search</a></p>
    <% } %>

    <div class="section-title">&#128188; Available Internships</div>

    <% if (internships.isEmpty()) { %>
        <div class="alert alert-error">No internships found. Try a different search term.</div>
    <% } else { %>
    <div class="cards-grid">
        <% for (Internship i : internships) { %>
        <div class="card">
            <h3><%= i.getTitle() %></h3>
            <p class="company">&#127970; <%= i.getCompanyName() %></p>
            <div class="tags">
                <span class="tag <%= i.getMode() %>"><%= i.getMode().toUpperCase() %></span>
                <span class="tag">&#128176; <%= i.getStipend() %></span>
                <span class="tag">&#8987; <%= i.getDuration() %></span>
            </div>
            <p class="info-row">&#128205; <span><%= i.getLocation() %></span></p>
            <p class="info-row">&#128101; <span><%= i.getSeats() %> seats</span> available</p>
            <p class="info-row">&#128736; <span><%= i.getSkillsRequired() %></span></p>
            <div class="card-footer">
                <span class="deadline">Deadline: <%= i.getDeadline() %></span>
                <a href="internship-detail.jsp?id=<%= i.getId() %>" class="btn btn-primary btn-sm">View Details</a>
            </div>
        </div>
        <% } %>
    </div>
    <% } %>
</div>

<footer>
    <p>&copy; 2025 InternHub. All rights reserved. | Built with Java &amp; MySQL</p>
</footer>

</body>
</html>
