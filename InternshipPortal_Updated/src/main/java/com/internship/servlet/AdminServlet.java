package com.internship.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.internship.dao.ApplicationDAO;
import com.internship.dao.UserDAO;

public class AdminServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("deleteUser".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            new UserDAO().deleteUser(id);
            res.sendRedirect("admin/users.jsp");

        } else if ("approveApplication".equals(action)) {
            int appId = Integer.parseInt(req.getParameter("appId"));
            new ApplicationDAO().updateStatus(appId, "accepted");
            res.sendRedirect("admin/applications.jsp");

        } else if ("rejectApplication".equals(action)) {
            int appId = Integer.parseInt(req.getParameter("appId"));
            new ApplicationDAO().updateStatus(appId, "rejected");
            res.sendRedirect("admin/applications.jsp");
        }
    }
}