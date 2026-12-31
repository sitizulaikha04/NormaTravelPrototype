package com.normatravel.model;

public class TourPackage {
    private int packageID;
    private String title;
    private String destination;
    private String duration;
    private double pricePerPax;
    private String status;

    public TourPackage() {}

    public TourPackage(int packageID, String title, String destination, String duration, double pricePerPax, String status) {
        this.packageID = packageID;
        this.title = title;
        this.destination = destination;
        this.duration = duration;
        this.pricePerPax = pricePerPax;
        this.status = status;
    }

    public int getPackageID() { return packageID; }
    public void setPackageID(int packageID) { this.packageID = packageID; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }
    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }
    public double getPricePerPax() { return pricePerPax; }
    public void setPricePerPax(double pricePerPax) { this.pricePerPax = pricePerPax; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}