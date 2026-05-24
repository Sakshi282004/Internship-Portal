<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.UserDAO,com.internship.model.User,java.util.List" %>
<%
    if (!"admin".equals(session.getAttribute("userRole"))) { response.sendRedirect("../login.jsp"); return; }
    UserDAO dao = new UserDAO();
    List<User> users = dao.getAllUsers();
    String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>Users - Admin</title>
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
            <a href="users.jsp" class="active">&#128100; Manage Users</a>
            <a href="internships.jsp">&#128188; Manage Internships</a>
            <a href="applications.jsp">&#128203; All Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>
    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">All Users (<%= users.size() %>)</h2>
        <div class="table-wrapper">
            <table>
                <tr><th>#</th><th>ID</th><th>Name</th><th>Email</th><th>Role</th><th>Phone</th><th>Action</th></tr>
                <% int sno=1; for (User u : users) { %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><%= u.getId() %></td>
                    <td><strong><%= u.getName() %></strong></td>
                    <td><%= u.getEmail() %></td>
                    <td><span class="tag"><%= u.getRole().toUpperCase() %></span></td>
                    <td><%= u.getPhone() != null ? u.getPhone() : "-" %></td>
                    <td>
                        <% if (!"admin".equals(u.getRole())) { %>
                        <form action="../AdminServlet" method="post" style="display:inline;"
                              onsubmit="return confirm('Delete this user and all their data?')">
                            <input type="hidden" name="action" value="deleteUser">
                            <input type="hidden" name="id" value="<%= u.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                        <% } else { %><span style="color:#888;font-size:12px;">Protected</span><% } %>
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
