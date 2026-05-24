<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.*,com.internship.model.*,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"company".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    int userId = (int) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    InternshipDAO iDao = new InternshipDAO();
    ApplicationDAO aDao = new ApplicationDAO();
    List<Internship> myInternships = iDao.getInternshipsByCompany(userId);
    List<Application> myApps = aDao.getApplicationsForCompany(userId);

    long openCount = myInternships.stream().filter(i -> "open".equals(i.getStatus())).count();
    long pendingApps = myApps.stream().filter(a -> "pending".equals(a.getStatus())).count();
    long acceptedApps = myApps.stream().filter(a -> "accepted".equals(a.getStatus())).count();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Dashboard - InternHub</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<nav class="navbar">
    <a class="brand" href="../index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="post-internship.jsp">Post Internship</a>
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
            <a href="dashboard.jsp" class="active">&#127968; Dashboard</a>
            <a href="post-internship.jsp">&#128221; Post Internship</a>
            <a href="my-internships.jsp">&#128188; My Internships</a>
            <a href="applications.jsp">&#128203; Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">Company Dashboard &#127970;</h2>

        <div class="stat-cards">
            <div class="stat-card">
                <div class="sc-num"><%= myInternships.size() %></div>
                <div class="sc-lbl">Total Internships</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= openCount %></div>
                <div class="sc-lbl">Open Internships</div>
            </div>
            <div class="stat-card orange">
                <div class="sc-num"><%= myApps.size() %></div>
                <div class="sc-lbl">Total Applications</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= acceptedApps %></div>
                <div class="sc-lbl">Accepted</div>
            </div>
        </div>

        <!-- QUICK ACTIONS -->
        <div style="margin-bottom:25px;">
            <a href="post-internship.jsp" class="btn btn-primary">+ Post New Internship</a>
            &nbsp;
            <a href="applications.jsp" class="btn btn-success">View Applications</a>
        </div>

        <!-- RECENT APPLICATIONS -->
        <div class="section-title">&#128203; Recent Applications</div>
        <div class="table-wrapper" style="margin-top:15px;">
            <table>
                <tr>
                    <th>Student</th>
                    <th>Internship</th>
                    <th>Applied On</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                <% int cnt = 0; for (Application a : myApps) { if (cnt >= 5) break; cnt++; %>
                <tr>
                    <td><strong><%= a.getStudentName() %></strong></td>
                    <td><%= a.getInternshipTitle() %></td>
                    <td><%= a.getAppliedAt().toString().substring(0,10) %></td>
                    <td><span class="badge badge-<%= a.getStatus() %>"><%= a.getStatus().toUpperCase() %></span></td>
                    <td>
                        <% if ("pending".equals(a.getStatus())) { %>
                        <form action="../ApplicationServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="app_id" value="<%= a.getId() %>">
                            <input type="hidden" name="status" value="accepted">
                            <button type="submit" class="btn btn-success btn-sm">Accept</button>
                        </form>
                        <form action="../ApplicationServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="app_id" value="<%= a.getId() %>">
                            <input type="hidden" name="status" value="rejected">
                            <button type="submit" class="btn btn-danger btn-sm">Reject</button>
                        </form>
                        <% } else { %>
                            <span style="color:#888;font-size:12px;">Reviewed</span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
                <% if (myApps.isEmpty()) { %>
                <tr><td colspan="5" style="text-align:center;color:#888;padding:20px;">No applications yet.</td></tr>
                <% } %>
            </table>
        </div>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
