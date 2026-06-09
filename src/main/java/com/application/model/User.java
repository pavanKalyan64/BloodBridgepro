package com.application.model;

public class User {

    private int    userId;
    private String name;
    private String email;
    private String password;
    private String bloodGroup;   // resolved name e.g. "B+"
    private String city;         // resolved name e.g. "Hyderabad"
    private String mobile;
    private String availability;

    // ── Getters ──────────────────────────────────────
    public int    getUserId()      { return userId; }
    public String getName()        { return name; }
    public String getEmail()       { return email; }
    public String getPassword()    { return password; }
    public String getBloodGroup()  { return bloodGroup; }
    public String getCity()        { return city; }
    public String getMobile()      { return mobile; }
    public String getAvailability(){ return availability; }

    // ── Setters ──────────────────────────────────────
    public void setUserId(int userId)            { this.userId = userId; }
    public void setName(String name)             { this.name = name; }
    public void setEmail(String email)           { this.email = email; }
    public void setPassword(String password)     { this.password = password; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }
    public void setCity(String city)             { this.city = city; }
    public void setMobile(String mobile)         { this.mobile = mobile; }
    public void setAvailability(String a)        { this.availability = a; }
}
