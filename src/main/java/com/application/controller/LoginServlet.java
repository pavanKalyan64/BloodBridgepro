package com.application.controller;

import java.io.IOException;
import com.application.dao.UserDao;
import com.application.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final UserDao dao = new UserDao();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        User user = dao.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            // Store everything – resolved names (not IDs) for display
            session.setAttribute("userId",       user.getUserId());
            session.setAttribute("username",     user.getName());
            session.setAttribute("email",        user.getEmail());
            session.setAttribute("bloodGroup",   user.getBloodGroup());
            session.setAttribute("city",         user.getCity());
            session.setAttribute("mobile",       user.getMobile());
            session.setAttribute("availability", user.getAvailability());

            System.out.println("LOGIN OK → " + user.getName()
                + " | blood=" + user.getBloodGroup()
                + " | city="  + user.getCity());

            response.sendRedirect("dashboard.jsp");
        } else {
            System.out.println("LOGIN FAILED → " + email);
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
