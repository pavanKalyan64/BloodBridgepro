package com.application.controller;

import java.io.IOException;
import java.util.List;

import com.application.dao.EmergencyDao;
import com.application.dao.DonationDao;
import com.application.model.EmergencyRequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/emergency")
public class EmergencyServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final EmergencyDao emergencyDao = new EmergencyDao();
    private final DonationDao  donationDao  = new DonationDao();

    // ── Blood compatibility map — donor blood → can donate TO ──
    private static final java.util.Map<String, String[]> CAN_DONATE_TO;
    static {
        CAN_DONATE_TO = new java.util.HashMap<>();
        CAN_DONATE_TO.put("O-",  new String[]{"O-","O+","A-","A+","B-","B+","AB-","AB+"});
        CAN_DONATE_TO.put("O+",  new String[]{"O+","A+","B+","AB+"});
        CAN_DONATE_TO.put("A-",  new String[]{"A-","A+","AB-","AB+"});
        CAN_DONATE_TO.put("A+",  new String[]{"A+","AB+"});
        CAN_DONATE_TO.put("B-",  new String[]{"B-","B+","AB-","AB+"});
        CAN_DONATE_TO.put("B+",  new String[]{"B+","AB+"});
        CAN_DONATE_TO.put("AB-", new String[]{"AB-","AB+"});
        CAN_DONATE_TO.put("AB+", new String[]{"AB+"});
    }

    // ── GET: list / filter ────────────────────────────
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String blood = request.getParameter("blood");
        String city  = request.getParameter("city");

        HttpSession session      = request.getSession(false);
        String      donorBlood   = null;
        boolean     autoFiltered = false;

        if (session != null && session.getAttribute("bloodGroup") != null) {
            donorBlood = (String) session.getAttribute("bloodGroup");
        }

        List<EmergencyRequest> list;

        // "Show all groups" link bypasses compatibility
        boolean showAll = "all".equals(blood);
        if (showAll) blood = null;

        // ── Logged-in donor with no manual filter → compatibility filter ──
        if (!showAll
                && (blood == null || blood.isEmpty())
                && donorBlood != null
                && !donorBlood.isEmpty()
                && !"—".equals(donorBlood)
                && CAN_DONATE_TO.containsKey(donorBlood)) {

            String[] compatibleGroups = CAN_DONATE_TO.get(donorBlood);
            list         = emergencyDao.getRequestsByBloodGroups(compatibleGroups, city);
            autoFiltered = true;

        } else {
            // Manual filter, show-all, or not logged in
            list = (blood != null && !blood.isEmpty()) || (city != null && !city.isEmpty())
                   ? emergencyDao.searchRequests(blood, city)
                   : emergencyDao.getAllOpenRequests();
        }

        request.setAttribute("emergencyList",  list);
        request.setAttribute("filterBlood",    blood);
        request.setAttribute("filterCity",     city);
        request.setAttribute("donorBlood",     donorBlood);
        request.setAttribute("autoFiltered",   autoFiltered);
        request.setAttribute("canDonateTo",
            donorBlood != null && CAN_DONATE_TO.containsKey(donorBlood)
            ? String.join(", ", CAN_DONATE_TO.get(donorBlood)) : "");

        request.getRequestDispatcher("emergency.jsp").forward(request, response);
    }

    // ── POST: add new / update status ─────────────────
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        // ── Mark Fulfilled → auto-log donation ────────
        if ("updateStatus".equals(action)) {

            int    requestId = Integer.parseInt(request.getParameter("id"));
            String newStatus = request.getParameter("status");

            if ("Fulfilled".equals(newStatus)) {

                HttpSession session   = request.getSession(false);
                int         donorId   = 0;
                String      donorName = "Unknown";

                // The logged-in user who clicked Fulfilled IS the donor
                if (session != null && session.getAttribute("userId") != null) {
                    donorId   = ((Integer) session.getAttribute("userId")).intValue();
                    donorName = (String) session.getAttribute("username");
                }

                // 1. Fetch the request to get hospital name
                EmergencyRequest er = emergencyDao.getRequestById(requestId);

                // 2. Update status and store donor_id
                emergencyDao.fulfillRequest(requestId, donorId);

                // 3. Auto-log donation history
                if (donorId > 0 && er != null) {
                    java.sql.Date today = new java.sql.Date(System.currentTimeMillis());
                    boolean logged = donationDao.addDonation(donorId, er.getHospital(), today);
                    System.out.println("Auto-logged donation for donor=" + donorName
                        + " | hospital=" + er.getHospital()
                        + " | logged=" + logged);
                }

            } else {
                // Cancelled — just update status
                emergencyDao.updateStatus(requestId, newStatus);
            }

            response.sendRedirect("emergency?fulfilled=1");
            return;
        }

        // ── Add new emergency request ──────────────────
        HttpSession session     = request.getSession(false);
        int         requestedBy = 0;
        if (session != null && session.getAttribute("userId") != null) {
            requestedBy = ((Integer) session.getAttribute("userId")).intValue();
        }

        EmergencyRequest req = new EmergencyRequest();
        req.setPatientName  (trim(request.getParameter("patientName")));
        req.setBloodGroup   (trim(request.getParameter("blood")));
        req.setHospital     (trim(request.getParameter("hospital")));
        req.setCity         (trim(request.getParameter("city")));
        req.setUrgencyLevel (trim(request.getParameter("urgencyLevel")));
        req.setRequestedBy  (requestedBy);

        try {
            req.setRequiredUnits(Integer.parseInt(request.getParameter("units")));
        } catch (Exception e) {
            req.setRequiredUnits(1);
        }

        boolean saved = emergencyDao.addRequest(req);
        response.sendRedirect(saved ? "emergency?success=1" : "emergency?error=1");
    }

    private String trim(String s) { return s != null ? s.trim() : ""; }
}
