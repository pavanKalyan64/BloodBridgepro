package com.application.model;

public class EmergencyRequest {

    private int    requestId;
    private String patientName;
    private String bloodGroup;    // resolved name from view
    private String hospital;
    private String city;          // resolved name from view
    private String urgencyLevel;
    private int    requiredUnits;
    private String status;
    private int    requestedBy;   // user_id (0 = guest)

    public int    getRequestId()     { return requestId; }
    public String getPatientName()   { return patientName; }
    public String getBloodGroup()    { return bloodGroup; }
    public String getHospital()      { return hospital; }
    public String getCity()          { return city; }
    public String getUrgencyLevel()  { return urgencyLevel; }
    public int    getRequiredUnits() { return requiredUnits; }
    public String getStatus()        { return status; }
    public int    getRequestedBy()   { return requestedBy; }

    public void setRequestId(int requestId)          { this.requestId = requestId; }
    public void setPatientName(String patientName)   { this.patientName = patientName; }
    public void setBloodGroup(String bloodGroup)     { this.bloodGroup = bloodGroup; }
    public void setHospital(String hospital)         { this.hospital = hospital; }
    public void setCity(String city)                 { this.city = city; }
    public void setUrgencyLevel(String urgencyLevel) { this.urgencyLevel = urgencyLevel; }
    public void setRequiredUnits(int requiredUnits)  { this.requiredUnits = requiredUnits; }
    public void setStatus(String status)             { this.status = status; }
    public void setRequestedBy(int requestedBy)      { this.requestedBy = requestedBy; }
}
