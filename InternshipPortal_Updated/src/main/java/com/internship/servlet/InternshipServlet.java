package com.internship.servlet;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.internship.dao.InternshipDAO;
import com.internship.model.Internship;

public class InternshipServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("post".equals(action)) {
            postInternship(req, res);
        } else if ("updateStatus".equals(action)) {
            updateStatus(req, res);
        } else if ("delete".equals(action)) {
            deleteInternship(req, res);
        }
    }

    private void postInternship(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        int companyId = (int) session.getAttribute("userId");

        Internship i = new Internship();
        i.setCompanyId(companyId);
        i.setTitle(req.getParameter("title"));
        i.setDescription(req.getParameter("description"));
        i.setSkillsRequired(req.getParameter("skills_required"));
        i.setStipend(req.getParameter("stipend"));
        i.setDuration(req.getParameter("duration"));
        i.setLocation(req.getParameter("location"));
        i.setMode(req.getParameter("mode"));
        i.setSeats(Integer.parseInt(req.getParameter("seats")));
        i.setDeadline(Date.valueOf(req.getParameter("deadline")));

        boolean ok = new InternshipDAO().postInternship(i);
        if (ok) {
            req.setAttribute("success", "Internship posted successfully!");
        } else {
            req.setAttribute("error", "Failed to post internship.");
        }
        req.getRequestDispatcher("company/post-internship.jsp").forward(req, res);
    }

    private void updateStatus(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        int id        = Integer.parseInt(req.getParameter("id"));
        String status = req.getParameter("status");
        new InternshipDAO().updateStatus(id, status);
        res.sendRedirect(req.getHeader("Referer"));
    }

    private void deleteInternship(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        new InternshipDAO().deleteInternship(id);
        res.sendRedirect(req.getHeader("Referer"));
    }
}