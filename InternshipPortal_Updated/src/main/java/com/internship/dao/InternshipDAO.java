package com.internship.dao;

import com.internship.model.Internship;
import com.internship.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InternshipDAO {

    // Get all open internships
    public List<Internship> getAllOpenInternships() {
        List<Internship> list = new ArrayList<>();
        String sql = "SELECT i.*, cp.company_name FROM internships i " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "WHERE i.status='open' ORDER BY i.posted_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapInternship(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Search internships by keyword
    public List<Internship> searchInternships(String keyword) {
        List<Internship> list = new ArrayList<>();
        String sql = "SELECT i.*, cp.company_name FROM internships i " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "WHERE i.status='open' AND (i.title LIKE ? OR i.skills_required LIKE ? OR i.location LIKE ? OR cp.company_name LIKE ?) " +
                     "ORDER BY i.posted_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1, kw); ps.setString(2, kw);
            ps.setString(3, kw); ps.setString(4, kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapInternship(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get internship by ID
    public Internship getInternshipById(int id) {
        String sql = "SELECT i.*, cp.company_name FROM internships i " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id WHERE i.id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapInternship(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Get internships posted by a company
    public List<Internship> getInternshipsByCompany(int companyId) {
        List<Internship> list = new ArrayList<>();
        String sql = "SELECT i.*, cp.company_name FROM internships i " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id " +
                     "WHERE i.company_id=? ORDER BY i.posted_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, companyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapInternship(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Post new internship
    public boolean postInternship(Internship i) {
        String sql = "INSERT INTO internships (company_id,title,description,skills_required,stipend,duration,location,mode,seats,deadline,status) " +
                     "VALUES (?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, i.getCompanyId());
            ps.setString(2, i.getTitle());
            ps.setString(3, i.getDescription());
            ps.setString(4, i.getSkillsRequired());
            ps.setString(5, i.getStipend());
            ps.setString(6, i.getDuration());
            ps.setString(7, i.getLocation());
            ps.setString(8, i.getMode());
            ps.setInt(9, i.getSeats());
            ps.setDate(10, i.getDeadline());
            ps.setString(11, "open");
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Update internship status
    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE internships SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Delete internship
    public boolean deleteInternship(int id) {
        String sql = "DELETE FROM internships WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // All internships for admin
    public List<Internship> getAllInternships() {
        List<Internship> list = new ArrayList<>();
        String sql = "SELECT i.*, cp.company_name FROM internships i " +
                     "JOIN company_profiles cp ON i.company_id = cp.user_id ORDER BY i.posted_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapInternship(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Internship mapInternship(ResultSet rs) throws SQLException {
        Internship i = new Internship();
        i.setId(rs.getInt("id"));
        i.setCompanyId(rs.getInt("company_id"));
        i.setCompanyName(rs.getString("company_name"));
        i.setTitle(rs.getString("title"));
        i.setDescription(rs.getString("description"));
        i.setSkillsRequired(rs.getString("skills_required"));
        i.setStipend(rs.getString("stipend"));
        i.setDuration(rs.getString("duration"));
        i.setLocation(rs.getString("location"));
        i.setMode(rs.getString("mode"));
        i.setSeats(rs.getInt("seats"));
        i.setDeadline(rs.getDate("deadline"));
        i.setStatus(rs.getString("status"));
        i.setPostedAt(rs.getTimestamp("posted_at"));
        return i;
    }
}
