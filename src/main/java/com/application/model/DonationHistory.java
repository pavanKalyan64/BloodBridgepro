package com.application.model;

import java.sql.Date;

public class DonationHistory {

    private int    donationId;
    private int    donorId;
    private Date   donationDate;
    private String hospital;

    // ── Getters ──────────────────────────────────────
    public int    getDonationId()   { return donationId; }
    public int    getDonorId()      { return donorId; }
    public Date   getDonationDate() { return donationDate; }
    public String getHospital()     { return hospital; }

    // ── Setters ──────────────────────────────────────
    public void setDonationId(int donationId)      { this.donationId = donationId; }
    public void setDonorId(int donorId)            { this.donorId = donorId; }
    public void setDonationDate(Date donationDate) { this.donationDate = donationDate; }
    public void setHospital(String hospital)       { this.hospital = hospital; }
}
