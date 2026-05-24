package com.internship.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Internship {
    private int id;
    private int companyId;
    private String companyName;
    private String title;
    private String description;
    private String skillsRequired;
    private String stipend;
    private String duration;
    private String location;
    private String mode;
    private int seats;
    private Date deadline;
    private String status;
    private Timestamp postedAt;

    public Internship() {}

    // Getters and Setters
    public int getId()                        { return id; }
    public void setId(int id)                 { this.id = id; }
    public int getCompanyId()                 { return companyId; }
    public void setCompanyId(int c)           { this.companyId = c; }
    public String getCompanyName()            { return companyName; }
    public void setCompanyName(String cn)     { this.companyName = cn; }
    public String getTitle()                  { return title; }
    public void setTitle(String t)            { this.title = t; }
    public String getDescription()            { return description; }
    public void setDescription(String d)      { this.description = d; }
    public String getSkillsRequired()         { return skillsRequired; }
    public void setSkillsRequired(String s)   { this.skillsRequired = s; }
    public String getStipend()                { return stipend; }
    public void setStipend(String s)          { this.stipend = s; }
    public String getDuration()               { return duration; }
    public void setDuration(String d)         { this.duration = d; }
    public String getLocation()               { return location; }
    public void setLocation(String l)         { this.location = l; }
    public String getMode()                   { return mode; }
    public void setMode(String m)             { this.mode = m; }
    public int getSeats()                     { return seats; }
    public void setSeats(int s)               { this.seats = s; }
    public Date getDeadline()                 { return deadline; }
    public void setDeadline(Date d)           { this.deadline = d; }
    public String getStatus()                 { return status; }
    public void setStatus(String s)           { this.status = s; }
    public Timestamp getPostedAt()            { return postedAt; }
    public void setPostedAt(Timestamp t)      { this.postedAt = t; }
}
