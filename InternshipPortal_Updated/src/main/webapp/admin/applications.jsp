<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.ApplicationDAO,com.internship.model.Application,java.util.List" %>
<%
    if (!"admin".equals(session.getAttribute("userRole"))) { response.sendRedirect("../login.jsp"); return; }
    ApplicationDAO dao = new ApplicationDAO();
    List<Application> apps = dao.getAllApplications();
    String userName = (String) session.getAttribute("userName");
    String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Applications - Admin</title>
<link rel="stylesheet" href="../css/style.css"></head>
<body>
<nav class="navbar">
    <a class="brand" href="../index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links"><a href="../LogoutServlet" class="btn-nav">Logout</a></div>
</nav>
<div class="dashboard-grid">
    <div class="sidebar">
        <div class="user-info">
            <div class="avatar">&#128737;</div>
            <p><%= userName %></p><small>Administrator</small>
        </div>
        <nav>
            <a href="dashboard.jsp">&#127968; Dashboard</a>
            <a href="users.jsp">&#128100; Manage Users</a>
            <a href="internships.jsp">&#128188; Manage Internships</a>
            <a href="applications.jsp" class="active">&#128203; All Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>
    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">All Applications (<%= apps.size() %>)</h2>

        <% if ("approved".equals(msg)) { %>
        <div class="alert alert-success">&#10003; Application approved! Student has been notified.</div>
        <% } else if ("rejected".equals(msg)) { %>
        <div class="alert alert-error">&#10007; Application rejected.</div>
        <% } %>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>#</th>
                    <th>Student</th>
                    <th>Internship</th>
                    <th>Company</th>
                    <th>Applied On</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                <% int sno=1; for (Application a : apps) { %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><strong><%= a.getStudentName() %></strong></td>
                    <td><%= a.getInternshipTitle() %></td>
                    <td><%= a.getCompanyName() %></td>
                    <td><%= a.getAppliedAt().toString().substring(0,10) %></td>
                    <td><span class="badge badge-<%= a.getStatus() %>"><%= a.getStatus().toUpperCase() %></span></td>
                    <td>
                        <% if ("pending".equals(a.getStatus())) { %>
                        <form action="../AdminServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="approveApplication">
                            <input type="hidden" name="appId" value="<%= a.getId() %>">
                            <button type="submit" class="btn btn-sm"
                                style="background:#2e7d32;color:#fff;border:none;border-radius:5px;padding:5px 12px;cursor:pointer;"
                                onclick="return confirm('Approve this application?')">
                                &#10003; Approve
                            </button>
                        </form>
                        <form action="../AdminServlet" method="post" style="display:inline;margin-left:5px;">
                            <input type="hidden" name="action" value="rejectApplication">
                            <input type="hidden" name="appId" value="<%= a.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm"
                                onclick="return confirm('Reject this application?')">
                                &#10007; Reject
                            </button>
                        </form>
                        <% } else if ("accepted".equals(a.getStatus())) { %>
                        <span style="color:#2e7d32;font-weight:600;">&#10003; Approved</span>
                        <% } else { %>
                        <span style="color:#c62828;font-weight:600;">&#10007; Rejected</span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>
<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
