package com.internship.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.internship.dao.UserDAO;
import com.internship.model.User;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String email    = req.getParameter("email").trim();
        String password = req.getParameter("password").trim();

        UserDAO dao  = new UserDAO();
        User   user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("user",     user);
            session.setAttribute("userId",   user.getId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("userRole", user.getRole());

            switch (user.getRole()) {
                case "admin":   res.sendRedirect("admin/dashboard.jsp");   break;
                case "company": res.sendRedirect("company/dashboard.jsp"); break;
                default:        res.sendRedirect("student/dashboard.jsp"); break;
            }
        } else {
            req.setAttribute("error", "Invalid email or password!");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }
}