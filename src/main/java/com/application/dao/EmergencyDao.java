package com.application.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.application.model.EmergencyRequest;
import com.application.utility.DbConnection;

public class EmergencyDao {

    // ── Get requests matching multiple blood groups (compatibility) ──
    public List<EmergencyRequest> getRequestsByBloodGroups(String[] groups, String city) {
        List<EmergencyRequest> list = new ArrayList<>();
        if (groups == null || groups.length == 0) return list;
        try {
            Connection con = DbConnection.getConnection();

            // Build IN clause: (?,?,?...)
            StringBuilder inClause = new StringBuilder();
            for (int i = 0; i < groups.length; i++) {
                inClause.append(i == 0 ? "?" : ",?");
            }

            String sql = "SELECT * FROM v_emergency_requests WHERE status='Open' " +
                         "AND blood_group IN (" + inClause + ")";
            if (city != null && !city.isEmpty()) sql += " AND LOWER(city) LIKE ?";
            sql += " ORDER BY FIELD(urgency_level,'Critical','High','Medium','Low'), created_at DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            int idx = 1;
            for (String g : groups) ps.setString(idx++, g);
            if (city != null && !city.isEmpty()) ps.setString(idx, "%" + city.toLowerCase() + "%");

            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Add new request ───────────────────────────────
    public boolean addRequest(EmergencyRequest req) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            int bloodId = getBloodGroupId(con, req.getBloodGroup());
            int cityId  = getOrCreateCityId(con, req.getCity());

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO emergency_requests " +
                "(patient_name, blood_group_id, hospital, city_id, urgency_level, required_units, status, requested_by) " +
                "VALUES (?, ?, ?, ?, ?, ?, 'Open', ?)");
            ps.setString(1, req.getPatientName());
            ps.setInt   (2, bloodId);
            ps.setString(3, req.getHospital());
            ps.setInt   (4, cityId);
            ps.setString(5, req.getUrgencyLevel());
            ps.setInt   (6, req.getRequiredUnits());
            if (req.getRequestedBy() > 0)
                ps.setInt(7, req.getRequestedBy());
            else
                ps.setNull(7, java.sql.Types.INTEGER);

            ok = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── Get single request by ID ──────────────────────
    public EmergencyRequest getRequestById(int requestId) {
        EmergencyRequest r = null;
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM v_emergency_requests WHERE request_id = ?");
            ps.setInt(1, requestId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) r = map(rs);
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return r;
    }

    // ── Fulfill request + store donor_id ─────────────
    public boolean fulfillRequest(int requestId, int donorId) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE emergency_requests SET status='Fulfilled', donor_id=? WHERE request_id=?");
            if (donorId > 0)
                ps.setInt(1, donorId);
            else
                ps.setNull(1, java.sql.Types.INTEGER);
            ps.setInt(2, requestId);
            ok = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── Update status only (for Cancel) ──────────────
    public boolean updateStatus(int requestId, String status) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE emergency_requests SET status=? WHERE request_id=?");
            ps.setString(1, status);
            ps.setInt   (2, requestId);
            ok = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── All Open requests sorted by urgency ──────────
    public List<EmergencyRequest> getAllOpenRequests() {
        return query(null, null);
    }

    // ── Filter by blood + city ────────────────────────
    public List<EmergencyRequest> searchRequests(String blood, String city) {
        return query(blood, city);
    }

    // ── Internal query via view ───────────────────────
    private List<EmergencyRequest> query(String blood, String city) {
        List<EmergencyRequest> list = new ArrayList<>();
        try {
            Connection con = DbConnection.getConnection();
            String sql = "SELECT * FROM v_emergency_requests WHERE status='Open'";
            if (blood != null && !blood.isEmpty()) sql += " AND blood_group = ?";
            if (city  != null && !city.isEmpty())  sql += " AND LOWER(city) LIKE ?";
            sql += " ORDER BY FIELD(urgency_level,'Critical','High','Medium','Low'), created_at DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            int idx = 1;
            if (blood != null && !blood.isEmpty()) ps.setString(idx++, blood);
            if (city  != null && !city.isEmpty())  ps.setString(idx,   "%" + city.toLowerCase() + "%");

            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Map ResultSet → model ─────────────────────────
    private EmergencyRequest map(ResultSet rs) throws Exception {
        EmergencyRequest r = new EmergencyRequest();
        r.setRequestId    (rs.getInt   ("request_id"));
        r.setPatientName  (rs.getString("patient_name"));
        r.setBloodGroup   (rs.getString("blood_group"));
        r.setHospital     (rs.getString("hospital"));
        r.setCity         (rs.getString("city"));
        r.setUrgencyLevel (rs.getString("urgency_level"));
        r.setRequiredUnits(rs.getInt   ("required_units"));
        r.setStatus       (rs.getString("status"));
        // requested_by may be null (guest) — getInt returns 0 for NULL
        r.setRequestedBy  (rs.getInt   ("requested_by"));
        return r;
    }

    // ── Helpers ───────────────────────────────────────
    private int getBloodGroupId(Connection con, String name) throws Exception {
        PreparedStatement ps = con.prepareStatement(
            "SELECT blood_group_id FROM blood_groups WHERE blood_group_name=?");
        ps.setString(1, name);
        ResultSet rs = ps.executeQuery();
        int id = rs.next() ? rs.getInt(1) : 1;
        rs.close(); ps.close();
        return id;
    }

    private int getOrCreateCityId(Connection con, String cityName) throws Exception {
        PreparedStatement sel = con.prepareStatement(
            "SELECT city_id FROM cities WHERE city_name=?");
        sel.setString(1, cityName);
        ResultSet rs = sel.executeQuery();
        if (rs.next()) { int id = rs.getInt(1); rs.close(); sel.close(); return id; }
        rs.close(); sel.close();
        PreparedStatement ins = con.prepareStatement(
            "INSERT INTO cities (city_name) VALUES (?)",
            PreparedStatement.RETURN_GENERATED_KEYS);
        ins.setString(1, cityName);
        ins.executeUpdate();
        ResultSet k = ins.getGeneratedKeys();
        int id = k.next() ? k.getInt(1) : 1;
        k.close(); ins.close();
        return id;
    }
}
