<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.InternshipDAO,com.internship.model.Internship,java.util.List" %>
<%
    if (!"admin".equals(session.getAttribute("userRole"))) { response.sendRedirect("../login.jsp"); return; }
    InternshipDAO dao = new InternshipDAO();
    List<Internship> list = dao.getAllInternships();
    String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Internships - Admin</title>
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
            <a href="internships.jsp" class="active">&#128188; Manage Internships</a>
            <a href="applications.jsp">&#128203; All Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>
    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">All Internships (<%= list.size() %>)</h2>
        <div class="table-wrapper">
            <table>
                <tr><th>#</th><th>Title</th><th>Company</th><th>Location</th><th>Stipend</th><th>Mode</th><th>Status</th><th>Action</th></tr>
                <% int sno=1; for (Internship i : list) { %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><strong><%= i.getTitle() %></strong></td>
                    <td><%= i.getCompanyName() %></td>
                    <td><%= i.getLocation() %></td>
                    <td>&#8377;<%= i.getStipend() %></td>
                    <td><span class="tag <%= i.getMode() %>"><%= i.getMode().toUpperCase() %></span></td>
                    <td><span class="badge badge-<%= i.getStatus() %>"><%= i.getStatus().toUpperCase() %></span></td>
                    <td>
                        <form action="../InternshipServlet" method="post" style="display:inline;"
                              onsubmit="return confirm('Delete this internship?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="<%= i.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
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
