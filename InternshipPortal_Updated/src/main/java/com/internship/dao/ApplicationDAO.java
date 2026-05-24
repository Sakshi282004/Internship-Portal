package com.internship.dao;

import com.internship.model.Application;
import com.internship.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ApplicationDAO {

    // Apply for internship
    public boolean applyForInternship(Application app) {
        String sql = "INSERT INTO applications (student_id, internship_id, cover_letter) VALUES (?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, app.getStudentId());
            ps.setInt(2, app.getInternshipId());
            ps.setString(3, app.getCoverLetter());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Check if student already applied
    public boolean hasApplied(int studentId, int internshipId) {
        String sql = "SELECT id FROM applications WHERE student_id=? AND internship_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ps.setInt(2, internshipId);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get applications by student
    public List<Application> getApplicationsByStudent(int studentId) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT a.*, u.name AS student_name, i.title AS internship_title, cp.company_name " +
                     "FROM applications a " +
                     "JOIN users u ON a.student_id = u.id " +
                     "JOIN internships i ON a.internship_id = i.id " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "WHERE a.student_id=? ORDER BY a.applied_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapApplication(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get applications for company's internships
    public List<Application> getApplicationsForCompany(int companyId) {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT a.*, u.name AS student_name, i.title AS internship_title, cp.company_name " +
                     "FROM applications a " +
                     "JOIN users u ON a.student_id = u.id " +
                     "JOIN internships i ON a.internship_id = i.id " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "WHERE i.company_id=? ORDER BY a.applied_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, companyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapApplication(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Update application status
    public boolean updateStatus(int appId, String status) {
        String sql = "UPDATE applications SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, appId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // All applications (admin)
    public List<Application> getAllApplications() {
        List<Application> list = new ArrayList<>();
        String sql = "SELECT a.*, u.name AS student_name, i.title AS internship_title, cp.company_name " +
                     "FROM applications a " +
                     "JOIN users u ON a.student_id = u.id " +
                     "JOIN internships i ON a.internship_id = i.id " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "ORDER BY a.applied_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapApplication(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Count stats
    public int countByStatus(String status) {
        String sql = status.equals("all") ?
                "SELECT COUNT(*) FROM applications" :
                "SELECT COUNT(*) FROM applications WHERE status=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (!status.equals("all")) ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Application mapApplication(ResultSet rs) throws SQLException {
        Application a = new Application();
        a.setId(rs.getInt("id"));
        a.setStudentId(rs.getInt("student_id"));
        a.setInternshipId(rs.getInt("internship_id"));
        a.setCoverLetter(rs.getString("cover_letter"));
        a.setStatus(rs.getString("status"));
        a.setAppliedAt(rs.getTimestamp("applied_at"));
        a.setStudentName(rs.getString("student_name"));
        a.setInternshipTitle(rs.getString("internship_title"));
        a.setCompanyName(rs.getString("company_name"));
        return a;
    }
}
