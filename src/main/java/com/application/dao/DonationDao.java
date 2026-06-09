package com.application.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.application.model.DonationHistory;
import com.application.utility.DbConnection;

public class DonationDao {

    // ── Get donor id using username ─────────────────────
    public int getDonorId(String username) {

        int donorId = 0;

        try {
            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT donor_id FROM donors WHERE username = ?");

            ps.setString(1, username);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                donorId = rs.getInt("donor_id");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return donorId;
    }

    // ── Add Donation ────────────────────────────────────
    public boolean addDonation(int donorId, String hospital, Date date) {

        boolean ok = false;

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO donation_history(donor_id, hospital, donation_date) VALUES(?,?,?)");

            ps.setInt(1, donorId);
            ps.setString(2, hospital);
            ps.setDate(3, date);

            ok = ps.executeUpdate() > 0;

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ok;
    }

    // ── Get Donation History ────────────────────────────
    public List<DonationHistory> getDonationsByDonorId(int donorId) {

        List<DonationHistory> list = new ArrayList<>();

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM donation_history WHERE donor_id=? ORDER BY donation_date DESC");

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(map(rs));
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ── Total Donations ─────────────────────────────────
    public int getTotalDonations(int donorId) {

        int count = 0;

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT COUNT(*) FROM donation_history WHERE donor_id=?");

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    // ── Last Donation Date ──────────────────────────────
    public Date getLastDonationDate(int donorId) {

        Date d = null;

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT MAX(donation_date) FROM donation_history WHERE donor_id=?");

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                d = rs.getDate(1);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return d;
    }

    // ── Delete Donation ─────────────────────────────────
    public boolean deleteDonation(int donationId, int donorId) {

        boolean ok = false;

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM donation_history WHERE donation_id=? AND donor_id=?");

            ps.setInt(1, donationId);
            ps.setInt(2, donorId);

            ok = ps.executeUpdate() > 0;

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return ok;
    }

    // ── Map ResultSet to Object ─────────────────────────
    private DonationHistory map(ResultSet rs) throws Exception {

        DonationHistory d = new DonationHistory();

        d.setDonationId(rs.getInt("donation_id"));
        d.setDonorId(rs.getInt("donor_id"));
        d.setHospital(rs.getString("hospital"));
        d.setDonationDate(rs.getDate("donation_date"));

        return d;
    }
}