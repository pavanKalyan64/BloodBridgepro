package com.application.controller;

import java.io.IOException;

import com.application.dao.UserDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-availability")
public class UpdateAvailabilityServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final UserDao dao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Use user_id (PK) — safe even if name changes
        Object userIdObj = session.getAttribute("userId");
        if (userIdObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = ((Integer) userIdObj).intValue();

        // Checkbox → "Yes" when checked, null when unchecked
        String availability = request.getParameter("availability");
        if (availability == null || !availability.equalsIgnoreCase("Yes")) {
            availability = "No";
        }

        boolean updated = dao.updateAvailability(userId, availability);
        System.out.println("Availability → " + availability + " for userId=" + userId + " | ok=" + updated);

        // Keep session in sync
        session.setAttribute("availability", availability);
        session.setAttribute("availUpdate",  updated ? "success" : "error");

        response.sendRedirect("dashboard.jsp");
    }
}
