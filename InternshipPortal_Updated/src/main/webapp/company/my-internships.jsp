<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.InternshipDAO,com.internship.model.Internship,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"company".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    int userId = (int) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    InternshipDAO dao = new InternshipDAO();
    List<Internship> myInternships = dao.getInternshipsByCompany(userId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Internships - InternHub</title>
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
            <a href="my-internships.jsp" class="active">&#128188; My Internships</a>
            <a href="applications.jsp">&#128203; Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">My Posted Internships</h2>

        <% if (myInternships.isEmpty()) { %>
            <div class="alert alert-info">No internships posted yet. <a href="post-internship.jsp">Post your first internship</a></div>
        <% } else { %>
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>#</th>
                    <th>Title</th>
                    <th>Location</th>
                    <th>Stipend</th>
                    <th>Deadline</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                <% int sno = 1; for (Internship i : myInternships) { %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><strong><%= i.getTitle() %></strong></td>
                    <td><%= i.getLocation() %></td>
                    <td>&#8377; <%= i.getStipend() %></td>
                    <td><%= i.getDeadline() %></td>
                    <td><span class="badge badge-<%= i.getStatus() %>"><%= i.getStatus().toUpperCase() %></span></td>
                    <td>
                        <% if ("open".equals(i.getStatus())) { %>
                        <form action="../InternshipServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="id" value="<%= i.getId() %>">
                            <input type="hidden" name="status" value="closed">
                            <button type="submit" class="btn btn-warning btn-sm">Close</button>
                        </form>
                        <% } else { %>
                        <form action="../InternshipServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="id" value="<%= i.getId() %>">
                            <input type="hidden" name="status" value="open">
                            <button type="submit" class="btn btn-success btn-sm">Reopen</button>
                        </form>
                        <% } %>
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
        <% } %>
    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
