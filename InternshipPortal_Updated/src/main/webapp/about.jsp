<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head><meta charset="UTF-8"><title>About - InternHub</title>
<link rel="stylesheet" href="css/style.css"></head>
<body>
<nav class="navbar">
    <a class="brand" href="index.jsp">Intern<span>Hub</span></a>
    <div class="navbar-links">
        <a href="index.jsp">Home</a>
        <a href="contact.jsp">Contact</a>
        <% if (session.getAttribute("userRole") == null) { %>
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="btn-nav">Register</a>
        <% } else { %>
            <a href="LogoutServlet" class="btn-nav">Logout</a>
        <% } %>
    </div>
</nav>
<div class="hero" style="padding:50px 30px;">
    <h1>About <span>InternHub</span></h1>
    <p>Connecting students with the best internship opportunities across India</p>
</div>
<div style="background:#fff;padding:35px;border-radius:12px;box-shadow:0 2px 12px rgba(0,0,0,0.08);max-width:800px;margin:0 auto;">

    <h2 style="color:#1a237e;margin-bottom:15px;">Our Mission</h2>
    <p style="line-height:1.8;color:#444;margin-bottom:20px;">
        InternHub is a dedicated online internship portal that bridges the gap between talented students and
        leading companies across India. Our platform makes it easy for students to discover, apply, and get
        placed in internships that match their skills and career goals.
    </p>

    <h2 style="color:#1a237e;margin-bottom:15px;">Who We Are</h2>
    <p style="line-height:1.8;color:#444;margin-bottom:20px;">
        We are a team of passionate developers and career enthusiasts who believe every student deserves
        access to quality internship opportunities. InternHub was built to eliminate the barriers between
        talent and opportunity — making the hiring process transparent, fast, and fair for both students
        and companies.
    </p>

    <h2 style="color:#1a237e;margin-bottom:15px;">Why Choose InternHub?</h2>
    <ul style="line-height:2;color:#444;margin-bottom:20px;padding-left:20px;">
        <li>&#9989; 100% free for students — no hidden charges</li>
        <li>&#9989; Verified company listings across India</li>
        <li>&#9989; Real-time application status tracking</li>
        <li>&#9989; Easy one-click apply with cover letter</li>
        <li>&#9989; Internships across IT, Marketing, Finance, and more</li>
        <li>&#9989; Dedicated dashboards for Students, Companies & Admin</li>
    </ul>

    <h2 style="color:#1a237e;margin-bottom:15px;">What We Offer</h2>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:18px;margin-bottom:20px;">
        <div style="padding:18px;background:#e8eaf6;border-radius:8px;">
            <h3 style="color:#1a237e;margin-bottom:8px;">&#128100; For Students</h3>
            <p style="font-size:14px;color:#555;">Browse hundreds of internships, apply with one click, and track your application status in real time. Build your career with top companies.</p>
        </div>
        <div style="padding:18px;background:#e8f5e9;border-radius:8px;">
            <h3 style="color:#2e7d32;margin-bottom:8px;">&#127970; For Companies</h3>
            <p style="font-size:14px;color:#555;">Post internship listings, receive applications, and hire the best talent from top colleges. Manage everything from your company dashboard.</p>
        </div>
        <div style="padding:18px;background:#fff3e0;border-radius:8px;">
            <h3 style="color:#e65100;margin-bottom:8px;">&#128081; For Admin</h3>
            <p style="font-size:14px;color:#555;">Full oversight of the platform — manage users, internships, and applications to keep InternHub running smoothly.</p>
        </div>
        <div style="padding:18px;background:#fce4ec;border-radius:8px;">
            <h3 style="color:#880e4f;margin-bottom:8px;">&#128270; Smart Search</h3>
            <p style="font-size:14px;color:#555;">Filter internships by location, domain, and duration. Find the perfect match for your skills and schedule.</p>
        </div>
    </div>

    <h2 style="color:#1a237e;margin-bottom:15px;">Our Vision</h2>
    <p style="line-height:1.8;color:#444;margin-bottom:20px;">
        We envision a future where no talented student misses out on a great internship due to lack of
        connections or resources. InternHub aims to become India's most trusted internship platform —
        empowering the next generation of professionals.
    </p>

    <h2 style="color:#1a237e;margin-bottom:15px;">Technology Stack</h2>
    <div class="tags">
        <span class="tag">Java Servlets</span>
        <span class="tag">JSP</span>
        <span class="tag">MySQL</span>
        <span class="tag">XAMPP</span>
        <span class="tag">Apache Tomcat</span>
        <span class="tag">JDBC</span>
        <span class="tag">HTML5</span>
        <span class="tag">CSS3</span>
    </div>
</div>