package com.application.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.application.model.User;
import com.application.utility.DbConnection;

public class UserDao {

    // ── Register new user ─────────────────────────────
    public boolean registerUser(User user) {
        boolean status = false;
        try {
            Connection con = DbConnection.getConnection();

            // Resolve blood_group_id
            int bloodGroupId = getBloodGroupId(con, user.getBloodGroup());
            // Resolve or create city_id
            int cityId = getOrCreateCityId(con, user.getCity());

            String sql = "INSERT INTO users (name, email, password, blood_group_id, city_id, mobile, availability) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setInt   (4, bloodGroupId);
            ps.setInt   (5, cityId);
            ps.setString(6, user.getMobile());
            ps.setString(7, user.getAvailability());

            status = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return status;
    }

    // ── Login – returns full flat row via v_users view ─
    public User loginUser(String email, String password) {
        User user = null;
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM v_users WHERE email = ? AND password = ?");
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User();
                user.setUserId      (rs.getInt   ("user_id"));
                user.setName        (rs.getString("name"));
                user.setEmail       (rs.getString("email"));
                user.setBloodGroup  (rs.getString("blood_group"));
                user.setCity        (rs.getString("city"));
                user.setMobile      (rs.getString("mobile"));
                user.setAvailability(rs.getString("availability"));
            }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }

    // ── Update availability ───────────────────────────
    public boolean updateAvailability(int userId, String availability) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET availability = ? WHERE user_id = ?");
            ps.setString(1, availability);
            ps.setInt   (2, userId);
            ok = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── Update profile ────────────────────────────────
    public boolean updateProfile(int userId, String name, String email,
                                  String mobile, String city, String bloodGroup) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            int bloodGroupId = getBloodGroupId(con, bloodGroup);
            int cityId       = getOrCreateCityId(con, city);

            PreparedStatement ps = con.prepareStatement(
                "UPDATE users SET name=?, email=?, mobile=?, city_id=?, blood_group_id=? WHERE user_id=?");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, mobile);
            ps.setInt   (4, cityId);
            ps.setInt   (5, bloodGroupId);
            ps.setInt   (6, userId);
            ok = ps.executeUpdate() > 0;
            ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── Update password ───────────────────────────────
    public boolean updatePassword(int userId, String oldPassword, String newPassword) {
        boolean ok = false;
        try {
            Connection con = DbConnection.getConnection();
            // Verify old password first
            PreparedStatement check = con.prepareStatement(
                "SELECT user_id FROM users WHERE user_id=? AND password=?");
            check.setInt   (1, userId);
            check.setString(2, oldPassword);
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                PreparedStatement upd = con.prepareStatement(
                    "UPDATE users SET password=? WHERE user_id=?");
                upd.setString(1, newPassword);
                upd.setInt   (2, userId);
                ok = upd.executeUpdate() > 0;
                upd.close();
            }
            rs.close(); check.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return ok;
    }

    // ── Search donors (joins via views) ──────────────
    public java.util.List<User> searchDonors(String bloodGroup, String city) {
        java.util.List<User> list = new java.util.ArrayList<>();
        try {
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM v_users WHERE blood_group=? AND LOWER(city)=LOWER(?) AND availability='Yes'");
            ps.setString(1, bloodGroup);
            ps.setString(2, city);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User u = new User();
                u.setUserId      (rs.getInt   ("user_id"));
                u.setName        (rs.getString("name"));
                u.setBloodGroup  (rs.getString("blood_group"));
                u.setCity        (rs.getString("city"));
                u.setMobile      (rs.getString("mobile"));
                list.add(u);
            }
            rs.close(); ps.close(); con.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // ── Helpers ───────────────────────────────────────
    private int getBloodGroupId(Connection con, String name) throws Exception {
        PreparedStatement ps = con.prepareStatement(
            "SELECT blood_group_id FROM blood_groups WHERE blood_group_name = ?");
        ps.setString(1, name);
        ResultSet rs = ps.executeQuery();
        int id = rs.next() ? rs.getInt(1) : 1;
        rs.close(); ps.close();
        return id;
    }

    private int getOrCreateCityId(Connection con, String cityName) throws Exception {
        PreparedStatement sel = con.prepareStatement(
            "SELECT city_id FROM cities WHERE city_name = ?");
        sel.setString(1, cityName);
        ResultSet rs = sel.executeQuery();
        if (rs.next()) {
            int id = rs.getInt(1);
            rs.close(); sel.close();
            return id;
        }
        rs.close(); sel.close();
        // Insert new city
        PreparedStatement ins = con.prepareStatement(
            "INSERT INTO cities (city_name) VALUES (?)",
            PreparedStatement.RETURN_GENERATED_KEYS);
        ins.setString(1, cityName);
        ins.executeUpdate();
        ResultSet keys = ins.getGeneratedKeys();
        int id = keys.next() ? keys.getInt(1) : 1;
        keys.close(); ins.close();
        return id;
    }
}
