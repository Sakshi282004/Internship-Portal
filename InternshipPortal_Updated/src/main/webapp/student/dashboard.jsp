<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.*,com.internship.model.*,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"student".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    int userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    InternshipDAO iDao = new InternshipDAO();
    ApplicationDAO aDao = new ApplicationDAO();
    List<Internship> allInternships = iDao.getAllOpenInternships();
    List<Application> myApps = aDao.getApplicationsByStudent(userId);

    long accepted = 0, pending = 0;
    for (Application a : myApps) {
        if ("accepted".equals(a.getStatus())) accepted++;
        if ("pending".equals(a.getStatus()))  pending++;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - InternHub</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="../index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="../index.jsp">Browse Internships</a>
        <a href="../LogoutServlet" class="btn-nav">Logout</a>
    </div>
</nav>

<div class="dashboard-grid">
    <!-- SIDEBAR -->
    <div class="sidebar">
        <div class="user-info">
            <div class="avatar"><%= userName.charAt(0) %></div>
            <p><%= userName %></p>
            <small>Student</small>
        </div>
        <nav>
            <a href="dashboard.jsp" class="active">&#127968; Dashboard</a>
            <a href="my-applications.jsp">&#128203; My Applications</a>
            <a href="../index.jsp">&#128188; Browse Internships</a>
            <a href="../contact.jsp">&#128222; Contact Us</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">Welcome back, <%= userName %>! &#128075;</h2>

        <div class="stat-cards">
            <div class="stat-card">
                <div class="sc-num"><%= allInternships.size() %></div>
                <div class="sc-lbl">Open Internships</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= myApps.size() %></div>
                <div class="sc-lbl">Applications Sent</div>
            </div>
            <div class="stat-card orange">
                <div class="sc-num"><%= pending %></div>
                <div class="sc-lbl">Pending</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= accepted %></div>
                <div class="sc-lbl">Accepted</div>
            </div>
        </div>

        <!-- RECENT INTERNSHIPS -->
        <div class="section-title">&#128188; Latest Internships</div>
        <div class="cards-grid" style="margin-top:15px;">
            <%
                int count = 0;
                for (Internship i : allInternships) {
                    if (count >= 4) break;
                    count++;
            %>
            <div class="card">
                <h3><%= i.getTitle() %></h3>
                <p class="company">&#127970; <%= i.getCompanyName() %></p>
                <div class="tags">
                    <span class="tag <%= i.getMode() %>"><%= i.getMode().toUpperCase() %></span>
                    <span class="tag">&#128176; <%= i.getStipend() %></span>
                </div>
                <p class="info-row">&#128205; <span><%= i.getLocation() %></span></p>
                <div class="card-footer">
                    <span class="deadline">Deadline: <%= i.getDeadline() %></span>
                    <a href="../internship-detail.jsp?id=<%= i.getId() %>" class="btn btn-primary btn-sm">Apply</a>
                </div>
            </div>
            <% } %>
        </div>

        <a href="../index.jsp" class="btn btn-outline" style="margin-top:15px;">View All Internships &#8594;</a>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
