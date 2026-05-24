<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.InternshipDAO, com.internship.model.Internship" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    InternshipDAO dao = new InternshipDAO();
    Internship i = dao.getInternshipById(id);
    if (i == null) { response.sendRedirect("index.jsp"); return; }

    String role = (String) session.getAttribute("userRole");
    Integer userId = (Integer) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= i.getTitle() %> - InternHub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">&#8592; Back to Listings</a>
        <% if (role == null) { %>
            <a href="login.jsp" class="btn-nav">Login to Apply</a>
        <% } else if ("student".equals(role)) { %>
            <a href="student/dashboard.jsp">My Dashboard</a>
        <% } %>
        <% if (role != null) { %><a href="LogoutServlet">Logout</a><% } %>
    </div>
</nav>

<div class="container">
    <div class="detail-box">
        <h2><%= i.getTitle() %></h2>
        <p class="meta">&#127970; <%= i.getCompanyName() %> &nbsp;|&nbsp; &#128205; <%= i.getLocation() %> &nbsp;|&nbsp; Posted: <%= i.getPostedAt() != null ? i.getPostedAt().toString().substring(0,10) : "N/A" %></p>

        <div class="tags" style="margin-bottom:18px;">
            <span class="tag <%= i.getMode() %>"><%= i.getMode().toUpperCase() %></span>
            <span class="badge badge-<%= i.getStatus() %>"><%= i.getStatus().toUpperCase() %></span>
        </div>

        <div class="detail-grid">
            <div class="detail-item">
                <label>&#128176; Stipend</label>
                <span>&#8377; <%= i.getStipend() %></span>
            </div>
            <div class="detail-item">
                <label>&#8987; Duration</label>
                <span><%= i.getDuration() %></span>
            </div>
            <div class="detail-item">
                <label>&#128101; Available Seats</label>
                <span><%= i.getSeats() %></span>
            </div>
            <div class="detail-item">
                <label>&#128197; Application Deadline</label>
                <span><%= i.getDeadline() %></span>
            </div>
        </div>

        <h3 style="margin-bottom:10px;color:#1a237e;">About This Internship</h3>
        <p class="desc"><%= i.getDescription() %></p>

        <h3 style="margin-bottom:10px;color:#1a237e;">Skills Required</h3>
        <div class="tags" style="margin-bottom:20px;">
            <% for (String skill : i.getSkillsRequired().split(",")) { %>
                <span class="tag"><%= skill.trim() %></span>
            <% } %>
        </div>

        <!-- APPLY SECTION -->
        <% if ("student".equals(role)) { %>
        <hr style="margin:20px 0;">
        <h3 style="margin-bottom:15px;color:#1a237e;">Apply for This Internship</h3>
        <form action="ApplicationServlet" method="post">
            <input type="hidden" name="action" value="apply">
            <input type="hidden" name="internship_id" value="<%= i.getId() %>">
            <div class="form-group">
                <label>Cover Letter / Why should we hire you?</label>
                <textarea name="cover_letter" placeholder="Write a brief cover letter..." rows="5" required></textarea>
            </div>
            <button type="submit" class="btn btn-success">&#128203; Submit Application</button>
        </form>
        <% } else if (role == null) { %>
        <div class="alert alert-info" style="margin-top:20px;">
            <a href="login.jsp"><strong>Login as Student</strong></a> to apply for this internship.
        </div>
        <% } %>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
