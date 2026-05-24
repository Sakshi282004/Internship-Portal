package com.internship.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.internship.dao.ApplicationDAO;
import com.internship.model.Application;

public class ApplicationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("apply".equals(action)) {
            applyForInternship(req, res);
        } else if ("updateStatus".equals(action)) {
            updateApplicationStatus(req, res);
        }
    }

    private void applyForInternship(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int studentId      = (int) session.getAttribute("userId");
        int internshipId   = Integer.parseInt(req.getParameter("internship_id"));
        String coverLetter = req.getParameter("cover_letter");

        ApplicationDAO dao = new ApplicationDAO();

        if (dao.hasApplied(studentId, internshipId)) {
            req.setAttribute("error", "You have already applied for this internship.");
        } else {
            Application app = new Application();
            app.setStudentId(studentId);
            app.setInternshipId(internshipId);
            app.setCoverLetter(coverLetter);
            boolean ok = dao.applyForInternship(app);
            if (ok) {
                req.setAttribute("success", "Application submitted successfully!");
            } else {
                req.setAttribute("error", "Failed to submit application.");
            }
        }
        res.sendRedirect("student/my-applications.jsp");
    }

    private void updateApplicationStatus(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        int appId     = Integer.parseInt(req.getParameter("app_id"));
        String status = req.getParameter("status");
        new ApplicationDAO().updateStatus(appId, status);
        res.sendRedirect(req.getHeader("Referer"));
    }
}