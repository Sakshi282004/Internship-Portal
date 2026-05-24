<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.internship.dao.*,com.internship.model.*,java.util.List" %>
<%
    if (session.getAttribute("userId") == null || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("../login.jsp"); return;
    }
    String userName = (String) session.getAttribute("userName");

    UserDAO uDao = new UserDAO();
    InternshipDAO iDao = new InternshipDAO();
    ApplicationDAO aDao = new ApplicationDAO();

    List<User> allUsers = uDao.getAllUsers();
    List<Internship> allInternships = iDao.getAllInternships();
    List<Application> allApplications = aDao.getAllApplications();
    int totalApps    = aDao.countByStatus("all");
    int pendingApps  = aDao.countByStatus("pending");
    int acceptedApps = aDao.countByStatus("accepted");
    int rejectedApps = aDao.countByStatus("rejected");

    // Count by mode
    int remoteCount = 0, onsiteCount = 0, hybridCount = 0, openCount = 0, closedCount = 0;
    for (Internship i : allInternships) {
        if ("remote".equals(i.getMode()))  remoteCount++;
        if ("onsite".equals(i.getMode()))  onsiteCount++;
        if ("hybrid".equals(i.getMode()))  hybridCount++;
        if ("open".equals(i.getStatus()))   openCount++;
        if ("closed".equals(i.getStatus())) closedCount++;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - InternHub</title>
    <link rel="stylesheet" href="../css/style.css">
    <style>
        .type-cards { display:flex; gap:14px; flex-wrap:wrap; margin-top:15px; margin-bottom:10px; }
        .type-card {
            background:#fff; border:2px solid #e3e8f0; border-radius:10px;
            padding:14px 22px; min-width:130px; text-align:center; box-shadow:0 2px 8px rgba(0,0,0,.06);
        }
        .type-card .tc-num { font-size:28px; font-weight:700; color:#1a237e; }
        .type-card .tc-lbl { font-size:12px; color:#666; margin-top:4px; text-transform:uppercase; letter-spacing:.5px; }
        .type-card.remote  { border-color:#1976d2; }
        .type-card.onsite  { border-color:#e65100; }
        .type-card.hybrid  { border-color:#6a1b9a; }
        .type-card.open-c  { border-color:#2e7d32; }
        .type-card.closed-c{ border-color:#c62828; }
    </style>
</head>
<body>

<nav class="navbar">
    <a class="brand" href="../index.jsp">Intern<span>Hub</span>
        <span style="font-size:12px;background:#ffca28;color:#1a237e;padding:2px 8px;border-radius:10px;margin-left:5px;">ADMIN</span>
    </a>
    <div class="navbar-links">
        <a href="../LogoutServlet" class="btn-nav">Logout</a>
    </div>
</nav>

<div class="dashboard-grid">
    <div class="sidebar">
        <div class="user-info">
            <div class="avatar">&#128737;</div>
            <p><%= userName %></p>
            <small>Administrator</small>
        </div>
        <nav>
            <a href="dashboard.jsp" class="active">&#127968; Dashboard</a>
            <a href="users.jsp">&#128100; Manage Users</a>
            <a href="internships.jsp">&#128188; Manage Internships</a>
            <a href="applications.jsp">&#128203; All Applications</a>
            <a href="../LogoutServlet">&#128682; Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 style="margin-bottom:20px;color:#1a237e;">Admin Dashboard &#128737;</h2>

        <!-- STAT CARDS -->
        <div class="stat-cards">
            <div class="stat-card">
                <div class="sc-num"><%= allUsers.size() %></div>
                <div class="sc-lbl">Total Users</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= allInternships.size() %></div>
                <div class="sc-lbl">Total Internships</div>
            </div>
            <div class="stat-card orange">
                <div class="sc-num"><%= totalApps %></div>
                <div class="sc-lbl">Total Applications</div>
            </div>
            <div class="stat-card orange">
                <div class="sc-num"><%= pendingApps %></div>
                <div class="sc-lbl">Pending</div>
            </div>
            <div class="stat-card green">
                <div class="sc-num"><%= acceptedApps %></div>
                <div class="sc-lbl">Accepted</div>
            </div>
            <div class="stat-card">
                <div class="sc-num"><%= rejectedApps %></div>
                <div class="sc-lbl">Rejected</div>
            </div>
        </div>

        <!-- INTERNSHIP TYPE BREAKDOWN -->
        <div class="section-title" style="margin-top:25px;">&#128202; Internships by Type &amp; Status</div>
        <div class="type-cards">
            <div class="type-card remote">
                <div class="tc-num"><%= remoteCount %></div>
                <div class="tc-lbl">&#128187; Remote</div>
            </div>
            <div class="type-card onsite">
                <div class="tc-num"><%= onsiteCount %></div>
                <div class="tc-lbl">&#127970; On-site</div>
            </div>
            <div class="type-card hybrid">
                <div class="tc-num"><%= hybridCount %></div>
                <div class="tc-lbl">&#128259; Hybrid</div>
            </div>
            <div class="type-card open-c">
                <div class="tc-num"><%= openCount %></div>
                <div class="tc-lbl">&#9679; Open</div>
            </div>
            <div class="type-card closed-c">
                <div class="tc-num"><%= closedCount %></div>
                <div class="tc-lbl">&#9679; Closed</div>
            </div>
        </div>

        <!-- RECENT APPLICATIONS -->
        <div class="section-title" style="margin-top:25px;">&#128203; Recent Applications</div>
        <div class="table-wrapper" style="margin-top:15px;margin-bottom:25px;">
            <table>
                <tr>
                    <th>#</th>
                    <th>Student Name</th>
                    <th>Internship</th>
                    <th>Company</th>
                    <th>Applied On</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                <%
                    int appCnt = 0;
                    for (Application ap : allApplications) {
                        if (appCnt >= 5) break;
                        appCnt++;
                %>
                <tr>
                    <td><%= appCnt %></td>
                    <td><strong><%= ap.getStudentName() %></strong></td>
                    <td><%= ap.getInternshipTitle() %></td>
                    <td><%= ap.getCompanyName() %></td>
                    <td><%= ap.getAppliedAt().toString().substring(0, 10) %></td>
                    <td>
                        <span class="badge badge-<%= ap.getStatus() %>">
                            <%= ap.getStatus().toUpperCase() %>
                        </span>
                    </td>
                    <td>
                        <% if ("pending".equals(ap.getStatus())) { %>
                        <form action="../AdminServlet" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="approveApplication">
                            <input type="hidden" name="appId" value="<%= ap.getId() %>">
                            <button type="submit" class="btn btn-sm"
                                style="background:#2e7d32;color:#fff;border:none;border-radius:5px;padding:4px 10px;cursor:pointer;font-size:12px;"
                                onclick="return confirm('Approve this application?')">&#10003; Approve</button>
                        </form>
                        <% } else if ("accepted".equals(ap.getStatus())) { %>
                        <span style="color:#2e7d32;font-size:12px;font-weight:600;">&#10003; Approved</span>
                        <% } else { %>
                        <span style="color:#c62828;font-size:12px;font-weight:600;">&#10007; Rejected</span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
        <a href="applications.jsp" class="btn btn-outline btn-sm">View All Applications</a>

        <!-- RECENT USERS -->
        <div class="section-title" style="margin-top:25px;">&#128100; Recent Users</div>
        <div class="table-wrapper" style="margin-top:15px;margin-bottom:25px;">
            <table>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Action</th>
                </tr>
                <%
                    int cnt = 0;
                    for (User u : allUsers) {
                        if (cnt >= 5) break;
                        cnt++;
                %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><strong><%= u.getName() %></strong></td>
                    <td><%= u.getEmail() %></td>
                    <td><span class="tag"><%= u.getRole().toUpperCase() %></span></td>
                    <td>
                        <% if (!"admin".equals(u.getRole())) { %>
                        <form action="../AdminServlet" method="post" style="display:inline;"
                              onsubmit="return confirm('Delete user?')">
                            <input type="hidden" name="action" value="deleteUser">
                            <input type="hidden" name="id" value="<%= u.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
        <a href="users.jsp" class="btn btn-outline btn-sm">View All Users</a>

        <!-- RECENT INTERNSHIPS -->
        <div class="section-title" style="margin-top:25px;">&#128188; Recent Internships</div>
        <div class="table-wrapper" style="margin-top:15px;">
            <table>
                <tr>
                    <th>Title</th>
                    <th>Company</th>
                    <th>Mode</th>
                    <th>Status</th>
                    <th>Deadline</th>
                    <th>Action</th>
                </tr>
                <%
                    cnt = 0;
                    for (Internship i : allInternships) {
                        if (cnt >= 5) break;
                        cnt++;
                %>
                <tr>
                    <td><strong><%= i.getTitle() %></strong></td>
                    <td><%= i.getCompanyName() %></td>
                    <td><span class="tag <%= i.getMode() %>"><%= i.getMode().toUpperCase() %></span></td>
                    <td>
                        <span class="badge badge-<%= i.getStatus() %>">
                            <%= i.getStatus().toUpperCase() %>
                        </span>
                    </td>
                    <td><%= i.getDeadline() %></td>
                    <td>
                        <form action="../InternshipServlet" method="post" style="display:inline;"
                              onsubmit="return confirm('Delete internship?')">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="<%= i.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
        <a href="internships.jsp" class="btn btn-outline btn-sm" style="margin-top:12px;">View All Internships</a>

    </div>
</div>

<footer><p>&copy; 2025 InternHub</p></footer>
</body>
</html>
