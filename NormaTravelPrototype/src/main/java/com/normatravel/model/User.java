package com.normatravel.model;

public class User {
    private int userID;
    private String fullName;
    private String email;
    private String phone;
    private String role;

    public User(int userID, String fullName, String email, String phone, String role) {
        this.userID = userID;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.role = role;
    }

    public int getUserID() { return userID; }
    public String getFullName() { return fullName; }
    public String getEmail() { return email; }
    public String getPhone() { return phone; }
    public String getRole() { return role; }
}