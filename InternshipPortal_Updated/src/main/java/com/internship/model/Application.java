package com.internship.model;

import java.sql.Timestamp;

public class Application {
    private int id;
    private int studentId;
    private int internshipId;
    private String coverLetter;
    private String status;
    private Timestamp appliedAt;

    // Extra fields for display
    private String studentName;
    private String internshipTitle;
    private String companyName;

    public Application() {}

    public int getId()                        { return id; }
    public void setId(int id)                 { this.id = id; }
    public int getStudentId()                 { return studentId; }
    public void setStudentId(int s)           { this.studentId = s; }
    public int getInternshipId()              { return internshipId; }
    public void setInternshipId(int i)        { this.internshipId = i; }
    public String getCoverLetter()            { return coverLetter; }
    public void setCoverLetter(String c)      { this.coverLetter = c; }
    public String getStatus()                 { return status; }
    public void setStatus(String s)           { this.status = s; }
    public Timestamp getAppliedAt()           { return appliedAt; }
    public void setAppliedAt(Timestamp t)     { this.appliedAt = t; }
    public String getStudentName()            { return studentName; }
    public void setStudentName(String s)      { this.studentName = s; }
    public String getInternshipTitle()        { return internshipTitle; }
    public void setInternshipTitle(String t)  { this.internshipTitle = t; }
    public String getCompanyName()            { return companyName; }
    public void setCompanyName(String c)      { this.companyName = c; }
}
