<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.ApplicationDAO,com.internship.model.Application,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"company".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    int userId = (int) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    ApplicationDAO dao = new ApplicationDAO();
    List<Application> apps = dao.getApplicationsForCompany(userId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Applications - InternHub</title>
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
            <a href="dashboard.jsp">&#127968; Dashboard</a>
            <a href="post-internship.jsp">&#128221; Post Internship</a>
            <a href="my-internships.jsp">&#128188; My Internships</a>
            <a href="applications.jsp" class="active">&#128203; Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">All Applications (<%= apps.size() %>)</h2>

        <% if (apps.isEmpty()) { %>
            <div class="alert alert-info">No applications received yet.</div>
        <% } else { %>
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>#</th>
                    <th>Student</th>
                    <th>Internship</th>
                    <th>Applied On</th>
                    <th>Status</th>
                    <th>Cover Letter</th>
                    <th>Actions</th>
                </tr>
                <% int sno = 1; for (Application a : apps) { %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><strong><%= a.getStudentName() %></strong></td>
                    <td><%= a.getInternshipTitle() %></td>
                    <td><%= a.getAppliedAt().toString().substring(0,10) %></td>
                    <td><span class="badge badge-<%= a.getStatus() %>"><%= a.getStatus().toUpperCase() %></span></td>
                    <td style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"
                        title="<%= a.getCoverLetter() != null ? a.getCoverLetter() : "" %>">
                        <%= a.getCoverLetter() != null ? a.getCoverLetter() : "-" %>
                    </td>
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
            </table>
        </div>
        <% } %>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
