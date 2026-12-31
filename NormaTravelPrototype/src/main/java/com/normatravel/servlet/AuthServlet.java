package com.normatravel.servlet;

import com.normatravel.dao.UserDAO;
import com.normatravel.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("login".equals(action)) {
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            User u = userDAO.login(email, password);
            if (u != null) {
                HttpSession session = req.getSession();
                session.setAttribute("currentUser", u);
                if ("admin".equals(u.getRole())) {
                    res.sendRedirect("list");
                } else {
                    res.sendRedirect("portal?action=catalog");
                }
            } else {
                req.setAttribute("error", "Email atau kata laluan salah.");
                req.getRequestDispatcher("login.jsp").forward(req, res);
            }
        } else if ("register".equals(action)) {
            boolean ok = userDAO.registerCustomer(
                req.getParameter("fullName"), req.getParameter("email"),
                req.getParameter("password"), req.getParameter("phone")
            );
            if (ok) {
                req.setAttribute("msg", "Pendaftaran berjaya! Sila log masuk.");
                req.getRequestDispatcher("login.jsp").forward(req, res);
            } else {
                req.setAttribute("error", "Email sudah didaftarkan.");
                req.getRequestDispatcher("register.jsp").forward(req, res);
            }
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            req.getSession().invalidate();
            res.sendRedirect("login.jsp");
        } else if ("lang".equals(action)) {
            String lang = req.getParameter("set");
            if ("BM".equals(lang) || "EN".equals(lang)) {
                req.getSession().setAttribute("lang", lang);
            }
            String ref = req.getHeader("Referer");
            res.sendRedirect(ref != null ? ref : "login.jsp");
        } else {
            res.sendRedirect("login.jsp");
        }
    }
}