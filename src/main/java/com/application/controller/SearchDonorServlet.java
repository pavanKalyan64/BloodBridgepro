package com.application.controller;

import java.io.IOException;
import java.util.List;

import com.application.dao.UserDao;
import com.application.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchDonorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final UserDao dao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String blood = request.getParameter("blood");
        String city  = request.getParameter("city");

        List<User> donors = null;
        if (blood != null && !blood.isEmpty() && city != null && !city.isEmpty()) {
            donors = dao.searchDonors(blood, city);
        }

        request.setAttribute("donors",      donors);
        request.setAttribute("filterBlood", blood);
        request.setAttribute("filterCity",  city);
        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}
