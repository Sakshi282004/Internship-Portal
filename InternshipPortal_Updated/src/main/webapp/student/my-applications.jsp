<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.ApplicationDAO,com.internship.model.Application,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"student".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    int userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
    ApplicationDAO dao = new ApplicationDAO();
    List<Application> apps = dao.getApplicationsByStudent(userId);
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Applications - InternHub</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .accepted-box {
            background: #e8f5e9;
            border: 2px solid #2e7d32;
            border-radius: 10px;
            padding: 20px 24px;
            margin-top: 10px;
        }
        .accepted-box h4 { color: #1b5e20; margin: 0 0 10px; font-size: 16px; }
        .accepted-box ol { margin: 8px 0 0 18px; color: #2e7d32; }
        .accepted-box ol li { margin-bottom: 6px; font-size: 14px; }
    </style>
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
    <div class="sidebar">
        <div class="user-info">
            <div class="avatar"><%= userName.charAt(0) %></div>
            <p><%= userName %></p>
            <small>Student</small>
        </div>
        <nav>
            <a href="dashboard.jsp">&#127968; Dashboard</a>
            <a href="my-applications.jsp" class="active">&#128203; My Applications</a>
            <a href="../index.jsp">&#128188; Browse Internships</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>
    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">My Applications</h2>
        <% if (error   != null) { %><div class="alert alert-error"><%= error %></div><% }
           if (success != null) { %><div class="alert alert-success"><%= success %></div><% } %>
        <% if (apps.isEmpty()) { %>
            <div class="alert alert-info">You haven't applied for any internship yet.
                <a href="../index.jsp">Browse internships</a></div>
        <% } else { %>
        <div class="table-wrapper">
            <table>
                <tr>
                    <th>#</th>
                    <th>Internship</th>
                    <th>Company</th>
                    <th>Applied On</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                <%
                    int sno = 1;
                    for (Application a : apps) {
                %>
                <tr>
                    <td><%= sno++ %></td>
                    <td><strong><%= a.getInternshipTitle() %></strong></td>
                    <td><%= a.getCompanyName() %></td>
                    <td><%= a.getAppliedAt().toString().substring(0,10) %></td>
                    <td><span class="badge badge-<%= a.getStatus() %>"><%= a.getStatus().toUpperCase() %></span></td>
                    <td><a href="../internship-detail.jsp?id=<%= a.getInternshipId() %>" class="btn btn-outline btn-sm">View</a></td>
                </tr>
                <% if ("accepted".equals(a.getStatus())) { %>
                <tr>
                    <td colspan="6" style="padding:0 10px 15px;">
                        <div class="accepted-box">
                            <h4>&#127881; Congratulations! Your application for "<%= a.getInternshipTitle() %>" has been APPROVED by Admin!</h4>
                            <p style="color:#1b5e20;font-size:14px;margin:0 0 8px;"><strong>Next Steps — Please follow these instructions:</strong></p>
                            <ol>
                                <li>Check your registered email inbox for the official offer letter from <strong><%= a.getCompanyName() %></strong>.</li>
                                <li>Reply to the offer email with your acceptance within <strong>3 working days</strong>.</li>
                                <li>Submit your college NOC (No Objection Certificate) to the company HR.</li>
                                <li>Complete any onboarding formalities or document verification requested by the company.</li>
                                <li>Join the company's intern orientation session as per the schedule communicated via email.</li>
                                <li>Contact InternHub support at <strong>support@internhub.com</strong> if you face any issues.</li>
                            </ol>
                        </div>
                    </td>
                </tr>
                <% } %>
                <% } %>
            </table>
        </div>
        <% } %>
    </div>
</div>
<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
