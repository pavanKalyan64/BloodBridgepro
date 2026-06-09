package com.application.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import com.application.dao.DonationDao;
import com.application.model.DonationHistory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/donation-history")
public class DonationServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final DonationDao dao = new DonationDao();

    // ── GET: load history page ────────────────────────
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Use userId directly from session — no extra DB lookup needed
        int donorId = ((Integer) session.getAttribute("userId")).intValue();

        List<DonationHistory> history  = dao.getDonationsByDonorId(donorId);
        int                   total    = dao.getTotalDonations(donorId);
        Date                  lastDate = dao.getLastDonationDate(donorId);

        request.setAttribute("donationList",      history);
        request.setAttribute("totalDonations",    total);
        request.setAttribute("lastDonationDate",  lastDate);
        request.setAttribute("donorId",           donorId);

        request.getRequestDispatcher("donation-history.jsp").forward(request, response);
    }

    // ── POST: add or delete ───────────────────────────
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int    donorId = ((Integer) session.getAttribute("userId")).intValue();
        String action  = request.getParameter("action");

        // ── Add ───────────────────────────────────────
        if ("add".equals(action)) {
            String hospital = request.getParameter("hospital");
            String dateStr  = request.getParameter("donationDate");

            if (hospital == null || hospital.trim().isEmpty()
                    || dateStr == null || dateStr.isEmpty()) {
                response.sendRedirect("donation-history?error=1");
                return;
            }
            try {
                Date date = Date.valueOf(dateStr);
                boolean ok = dao.addDonation(donorId, hospital.trim(), date);
                response.sendRedirect(ok ? "donation-history?success=1" : "donation-history?error=1");
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("donation-history?error=1");
            }
            return;
        }

        // ── Delete ────────────────────────────────────
        if ("delete".equals(action)) {
            try {
                int donationId = Integer.parseInt(request.getParameter("donationId"));
                dao.deleteDonation(donationId, donorId);
            } catch (Exception e) { e.printStackTrace(); }
            response.sendRedirect("donation-history");
        }
    }
}
