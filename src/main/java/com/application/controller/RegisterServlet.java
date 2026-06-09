package com.application.controller;

import java.io.IOException;

import com.application.dao.UserDao;
import com.application.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final UserDao dao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name         = request.getParameter("name");
        String email        = request.getParameter("email");
        String password     = request.getParameter("password");
        String blood        = request.getParameter("blood");
        String city         = request.getParameter("city");
        String mobile       = request.getParameter("mobile");
        String availability = request.getParameter("availability");

        // Basic validation
        if (name == null || email == null || password == null
                || blood == null || city == null || mobile == null) {
            response.sendRedirect("register.jsp?error=missing");
            return;
        }

        User u = new User();
        u.setName        (name.trim());
        u.setEmail       (email.trim());
        u.setPassword    (password);
        u.setBloodGroup  (blood.trim());
        u.setCity        (city.trim());
        u.setMobile      (mobile.trim());
        u.setAvailability(availability != null ? availability : "No");

        boolean status = dao.registerUser(u);
        System.out.println("Registration status: " + status + " for " + email);

        if (status) {
            response.sendRedirect("login.jsp?registered=1");
        } else {
            response.sendRedirect("register.jsp?error=failed");
        }
    }
}
