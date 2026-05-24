================================================================
  ONLINE INTERNSHIP PORTAL - InternHub
  Built with: Java Servlets + JSP + MySQL (XAMPP) + Tomcat
================================================================

PROJECT OVERVIEW:
-----------------
A fully functional Online Internship Portal similar to Unstop.com.
Three roles: Student, Company, Admin — each with their own dashboard.

FEATURES:
---------
  Students:
    - Register / Login
    - Browse & Search Internships
    - View Internship Details
    - Apply with Cover Letter
    - Track Application Status (Pending / Accepted / Rejected)

  Companies:
    - Register / Login
    - Post New Internships
    - View & Manage Posted Internships (Open/Close/Delete)
    - Review Applications (Accept / Reject)

  Admin:
    - View all Users, Internships, Applications
    - Delete Users / Internships
    - Full oversight dashboard

================================================================
  STEP-BY-STEP HOW TO RUN
================================================================

PREREQUISITES:
--------------
1. XAMPP installed (https://www.apachefriends.org/)
2. Apache Tomcat 10.x installed (https://tomcat.apache.org/download-10.cgi)
3. Java JDK 11 or higher
4. Eclipse IDE (or IntelliJ IDEA with "Jakarta EE" support)
   OR just use the pre-built WAR method below

================================================================
  METHOD 1: ECLIPSE IDE (RECOMMENDED FOR BEGINNERS)
================================================================

STEP 1 — SET UP DATABASE
--------------------------
a) Start XAMPP → Start Apache + MySQL
b) Open browser → go to: http://localhost/phpmyadmin
c) Click "SQL" tab at the top
d) Copy-paste the entire content of: database/internship_portal.sql
e) Click "Go" → Database + sample data will be created

STEP 2 — IMPORT PROJECT IN ECLIPSE
------------------------------------
a) Open Eclipse IDE
b) File → Import → Maven → Existing Maven Projects
c) Browse to the "InternshipPortal" folder → Finish
d) Wait for Maven to download dependencies automatically

STEP 3 — ADD TOMCAT SERVER
-----------------------------
a) Window → Preferences → Server → Runtime Environments
b) Add → Apache Tomcat v10.x → Browse to your Tomcat folder → Finish

STEP 4 — DEPLOY & RUN
-----------------------
a) Right-click the project → Run As → Run on Server
b) Select your Tomcat server → Finish
c) Browser opens automatically at: http://localhost:8080/InternshipPortal/

================================================================
  METHOD 2: MANUAL WAR DEPLOYMENT (SIMPLER)
================================================================

STEP 1 — SET UP DATABASE
  Same as Method 1, Step 1 above

STEP 2 — BUILD THE WAR FILE
a) Open Command Prompt / Terminal
b) Navigate to InternshipPortal folder
c) Run: mvn clean package
d) WAR file created at: target/InternshipPortal.war

STEP 3 — DEPLOY TO TOMCAT
a) Copy InternshipPortal.war to: [Tomcat]/webapps/
b) Start Tomcat: [Tomcat]/bin/startup.bat (Windows) or startup.sh (Linux)
c) Open browser: http://localhost:8080/InternshipPortal/

================================================================
  LOGIN CREDENTIALS
================================================================

  ADMIN:
    Email:    admin@internportal.com
    Password: admin123

  STUDENT (Sample):
    Email:    rahul@gmail.com
    Password: student123

  COMPANY 1 (TechCorp):
    Email:    hr@techcorp.com
    Password: company123

  COMPANY 2 (Innovate Labs):
    Email:    hr@innovatelabs.com
    Password: company123

  COMPANY 3 (DataSoft):
    Email:    hr@datasoft.com
    Password: company123

  OR: Register as a new Student or Company from the Register page!

================================================================
  PROJECT STRUCTURE
================================================================

InternshipPortal/
├── pom.xml                            ← Maven build file
├── database/
│   └── internship_portal.sql          ← Run in phpMyAdmin
└── src/main/
    ├── java/com/internship/
    │   ├── model/                     ← Java model classes
    │   │   ├── User.java
    │   │   ├── Internship.java
    │   │   └── Application.java
    │   ├── dao/                       ← Database access
    │   │   ├── UserDAO.java
    │   │   ├── InternshipDAO.java
    │   │   └── ApplicationDAO.java
    │   ├── servlet/                   ← Controller servlets
    │   │   ├── LoginServlet.java
    │   │   ├── RegisterServlet.java
    │   │   ├── InternshipServlet.java
    │   │   ├── ApplicationServlet.java
    │   │   ├── AdminServlet.java
    │   │   ├── ContactServlet.java
    │   │   └── LogoutServlet.java
    │   └── util/
    │       └── DBConnection.java      ← MySQL connection
    └── webapp/
        ├── index.jsp                  ← Home page
        ├── login.jsp
        ├── register.jsp
        ├── about.jsp
        ├── contact.jsp
        ├── internship-detail.jsp
        ├── css/style.css
        ├── student/
        │   ├── dashboard.jsp
        │   └── my-applications.jsp
        ├── company/
        │   ├── dashboard.jsp
        │   ├── post-internship.jsp
        │   ├── my-internships.jsp
        │   └── applications.jsp
        ├── admin/
        │   ├── dashboard.jsp
        │   ├── users.jsp
        │   ├── internships.jsp
        │   └── applications.jsp
        └── WEB-INF/
            └── web.xml

================================================================
  DATABASE CONFIGURATION
================================================================

File: src/main/java/com/internship/util/DBConnection.java

  URL:      jdbc:mysql://localhost:3306/internship_portal
  USER:     root
  PASSWORD: (empty by default for XAMPP)

If your MySQL has a password, change:
  private static final String PASSWORD = "your_password_here";

================================================================
  TROUBLESHOOTING
================================================================

Q: ClassNotFoundException for MySQL Driver?
A: Make sure pom.xml dependency is present OR add mysql-connector-j.jar
   manually to WEB-INF/lib/

Q: HTTP 404 error?
A: Make sure project is deployed and Tomcat is running.
   Check URL: http://localhost:8080/InternshipPortal/

Q: Cannot connect to database?
A: 1) XAMPP MySQL must be running
   2) Run the SQL script first in phpMyAdmin
   3) Check DBConnection.java credentials

Q: Port 8080 conflict?
A: Change Tomcat port in [Tomcat]/conf/server.xml

================================================================
  BUILT BY: Java Web Development
  TECHNOLOGY: Java + JSP + Servlets + MySQL + XAMPP + Tomcat
================================================================
