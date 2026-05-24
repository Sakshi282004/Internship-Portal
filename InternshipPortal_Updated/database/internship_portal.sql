-- ============================================================
--  ONLINE INTERNSHIP PORTAL - DATABASE SETUP
--  Run this in phpMyAdmin (XAMPP)
-- ============================================================

CREATE DATABASE IF NOT EXISTS internship_portal;
USE internship_portal;

SET FOREIGN_KEY_CHECKS = 0;

-- -------------------------------------------------------
-- TABLE: users
-- -------------------------------------------------------
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('student','company','admin') DEFAULT 'student',
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------
-- TABLE: student_profiles
-- -------------------------------------------------------
DROP TABLE IF EXISTS student_profiles;
CREATE TABLE student_profiles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    college VARCHAR(200),
    degree VARCHAR(100),
    branch VARCHAR(100),
    graduation_year INT,
    skills TEXT,
    resume_path VARCHAR(300),
    bio TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------
-- TABLE: company_profiles
-- -------------------------------------------------------
DROP TABLE IF EXISTS company_profiles;
CREATE TABLE company_profiles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    company_name VARCHAR(200),
    website VARCHAR(200),
    industry VARCHAR(100),
    location VARCHAR(150),
    description TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------
-- TABLE: internships
-- -------------------------------------------------------
DROP TABLE IF EXISTS internships;
CREATE TABLE internships (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    skills_required TEXT,
    stipend VARCHAR(50),
    duration VARCHAR(50),
    location VARCHAR(150),
    mode ENUM('remote','onsite','hybrid') DEFAULT 'remote',
    seats INT DEFAULT 1,
    deadline DATE,
    status ENUM('open','closed') DEFAULT 'open',
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------
-- TABLE: applications  (InnoDB - was wrongly MyISAM)
-- -------------------------------------------------------
DROP TABLE IF EXISTS applications;
CREATE TABLE applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    internship_id INT NOT NULL,
    cover_letter TEXT,
    status ENUM('pending','accepted','rejected') DEFAULT 'pending',
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_application (student_id, internship_id),
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (internship_id) REFERENCES internships(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- -------------------------------------------------------
-- TABLE: contacts
-- -------------------------------------------------------
DROP TABLE IF EXISTS contacts;
CREATE TABLE contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    message TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;

-- -------------------------------------------------------
-- SAMPLE DATA
-- -------------------------------------------------------

-- Admin user (password: admin123)
INSERT INTO users (name, email, password, role) VALUES
('Admin', 'admin@internportal.com', 'admin123', 'admin');

-- Company users (password: company123)
INSERT INTO users (name, email, password, role) VALUES
('TechCorp HR',    'hr@techcorp.com',      'company123', 'company'),
('Innovate Labs',  'hr@innovatelabs.com',  'company123', 'company'),
('DataSoft India', 'hr@datasoft.com',      'company123', 'company');

-- Company profiles
INSERT INTO company_profiles (user_id, company_name, website, industry, location, description) VALUES
(2, 'TechCorp Pvt Ltd',  'www.techcorp.com',      'Information Technology',  'Pune, Maharashtra',      'Leading IT company providing software solutions.'),
(3, 'Innovate Labs',     'www.innovatelabs.com',  'Research & Development',  'Bangalore, Karnataka',   'R&D startup focused on AI and ML solutions.'),
(4, 'DataSoft India',    'www.datasoft.in',       'Data Analytics',          'Mumbai, Maharashtra',    'Data analytics and business intelligence firm.');

-- Student user (password: student123)
INSERT INTO users (name, email, password, role) VALUES
('Rahul Sharma', 'rahul@gmail.com', 'student123', 'student');

-- Student profile
INSERT INTO student_profiles (user_id, college, degree, branch, graduation_year, skills, bio) VALUES
(5, 'Walchand College of Engineering, Sangli', 'B.E.', 'Computer Engineering', 2026,
 'Java, Python, HTML, CSS, MySQL',
 'Passionate developer looking for internship opportunities.');

-- Sample internships
INSERT INTO internships (company_id, title, description, skills_required, stipend, duration, location, mode, seats, deadline, status) VALUES
(2, 'Java Backend Developer Intern',
 'Work on enterprise Java applications using Spring Boot and MySQL. Build REST APIs and contribute to real client projects.',
 'Java, Spring Boot, MySQL, REST API', '8000/month', '3 Months', 'Pune, Maharashtra', 'hybrid', 5, '2026-07-31', 'open'),

(2, 'Frontend Developer Intern',
 'Design and develop responsive web pages using HTML, CSS, JavaScript and React.',
 'HTML, CSS, JavaScript, React', '6000/month', '2 Months', 'Pune, Maharashtra', 'remote', 3, '2026-07-15', 'open'),

(3, 'Machine Learning Intern',
 'Research and implement ML models for computer vision and NLP tasks.',
 'Python, TensorFlow, Scikit-learn, pandas', '10000/month', '6 Months', 'Bangalore, Karnataka', 'onsite', 2, '2026-08-15', 'open'),

(3, 'Data Science Intern',
 'Analyze large datasets, create dashboards and generate business insights.',
 'Python, R, Tableau, SQL', '9000/month', '3 Months', 'Bangalore, Karnataka', 'hybrid', 4, '2026-08-01', 'open'),

(4, 'Database Administrator Intern',
 'Manage and optimize MySQL databases, write complex queries and stored procedures.',
 'MySQL, SQL, Database Design', '7000/month', '2 Months', 'Mumbai, Maharashtra', 'onsite', 3, '2026-07-20', 'open'),

(4, 'Android App Developer Intern',
 'Build Android applications using Java/Kotlin and integrate backend APIs.',
 'Java, Android Studio, REST API, Firebase', '8500/month', '4 Months', 'Mumbai, Maharashtra', 'remote', 2, '2026-09-01', 'open');

SELECT 'Database setup complete!' AS Message;