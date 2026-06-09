package com.application.controller;

import java.io.IOException;

import com.application.dao.UserDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-profile")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final UserDao dao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int    userId = ((Integer) session.getAttribute("userId")).intValue();
        String action = request.getParameter("action");

        // ══ UPDATE PERSONAL INFO ══════════════════════
        if ("updateInfo".equals(action)) {

            String name       = trim(request.getParameter("name"));
            String email      = trim(request.getParameter("email"));
            String mobile     = trim(request.getParameter("mobile"));
            String city       = trim(request.getParameter("city"));
            String bloodGroup = trim(request.getParameter("bloodGroup"));

            if (name.isEmpty() || email.isEmpty() || mobile.isEmpty() || city.isEmpty()) {
                session.setAttribute("profileUpdateError", "All fields are required.");
                response.sendRedirect("edit-profile.jsp");
                return;
            }

            boolean ok = dao.updateProfile(userId, name, email, mobile, city, bloodGroup);

            if (ok) {
                // Refresh session with new values
                session.setAttribute("username",   name);
                session.setAttribute("email",      email);
                session.setAttribute("mobile",     mobile);
                session.setAttribute("city",       city);
                session.setAttribute("bloodGroup", bloodGroup);
                session.setAttribute("profileUpdateSuccess", "Profile updated successfully!");
            } else {
                session.setAttribute("profileUpdateError", "Update failed. Please try again.");
            }

            response.sendRedirect("edit-profile.jsp");
            return;
        }

        // ══ CHANGE PASSWORD ═══════════════════════════
        if ("changePassword".equals(action)) {

            String currentPwd = request.getParameter("currentPassword");
            String newPwd     = request.getParameter("newPassword");
            String confirmPwd = request.getParameter("confirmPassword");

            if (isEmpty(currentPwd) || isEmpty(newPwd) || isEmpty(confirmPwd)) {
                session.setAttribute("profileUpdateError", "All password fields are required.");
                response.sendRedirect("edit-profile.jsp");
                return;
            }

            if (!newPwd.equals(confirmPwd)) {
                session.setAttribute("profileUpdateError", "New passwords do not match.");
                response.sendRedirect("edit-profile.jsp");
                return;
            }

            if (newPwd.length() < 6) {
                session.setAttribute("profileUpdateError", "Password must be at least 6 characters.");
                response.sendRedirect("edit-profile.jsp");
                return;
            }

            boolean ok = dao.updatePassword(userId, currentPwd, newPwd);

            if (ok) {
                session.setAttribute("profileUpdateSuccess", "Password changed successfully!");
            } else {
                session.setAttribute("profileUpdateError",
                    "Current password is incorrect. Please try again. (password)");
            }

            response.sendRedirect("edit-profile.jsp");
        }
    }

    private String trim(String s)    { return s != null ? s.trim() : ""; }
    private boolean isEmpty(String s){ return s == null || s.trim().isEmpty(); }
}
