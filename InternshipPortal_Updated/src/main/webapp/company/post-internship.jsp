<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("userId") == null || !"company".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    String userName = (String) session.getAttribute("userName");
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Post Internship - InternHub</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="../index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="../LogoutServlet" class="btn-nav">Logout</a>
    </div>
</nav>

<div class="dashboard-grid">
    <div class="sidebar">
        <div class="user-info">
            <div class="avatar"><%= userName.charAt(0) %></div>
            <p><%= userName %></p>
            <small>Company</small>
        </div>
        <nav>
            <a href="dashboard.jsp">&#127968; Dashboard</a>
            <a href="post-internship.jsp" class="active">&#128221; Post Internship</a>
            <a href="my-internships.jsp">&#128188; My Internships</a>
            <a href="applications.jsp">&#128203; Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">Post New Internship</h2>

        <% if (error   != null) { %><div class="alert alert-error"><%= error %></div><% }
           if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>

        <div style="background:#fff;padding:28px;border-radius:10px;box-shadow:0 2px 10px rgba(0,0,0,0.08);">
            <form action="../InternshipServlet" method="post">
                <input type="hidden" name="action" value="post">

                <div style="display:grid;grid-template-columns:1fr 1fr;gap:18px;">
                    <div class="form-group">
                        <label>Internship Title *</label>
                        <input type="text" name="title" placeholder="e.g. Java Developer Intern" required>
                    </div>
                    <div class="form-group">
                        <label>Location *</label>
                        <input type="text" name="location" placeholder="e.g. Pune, Maharashtra" required>
                    </div>
                    <div class="form-group">
                        <label>Stipend (per month) *</label>
                        <input type="text" name="stipend" placeholder="e.g. 8000/month" required>
                    </div>
                    <div class="form-group">
                        <label>Duration *</label>
                        <input type="text" name="duration" placeholder="e.g. 3 Months" required>
                    </div>
                    <div class="form-group">
                        <label>Mode *</label>
                        <select name="mode" required>
                            <option value="remote">Remote</option>
                            <option value="onsite">Onsite</option>
                            <option value="hybrid">Hybrid</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Number of Seats *</label>
                        <input type="number" name="seats" min="1" value="1" required>
                    </div>
                    <div class="form-group">
                        <label>Application Deadline *</label>
                        <input type="date" name="deadline" required>
                    </div>
                    <div class="form-group">
                        <label>Skills Required *</label>
                        <input type="text" name="skills_required" placeholder="e.g. Java, MySQL, HTML" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Internship Description *</label>
                    <textarea name="description" rows="5" placeholder="Describe the internship role, responsibilities and requirements..." required></textarea>
                </div>

                <button type="submit" class="btn btn-primary" style="padding:12px 30px;font-size:15px;">
                    &#128221; Post Internship
                </button>
            </form>
        </div>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
