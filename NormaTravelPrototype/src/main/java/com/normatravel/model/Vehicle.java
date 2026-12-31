package com.normatravel.model;

public class Vehicle {
    private int id;
    private String plateNumber;
    private String brandModel;
    private String type;
    private int capacity;
    private double pricePerDay;
    private String status;

    public Vehicle() {}

    public Vehicle(int id, String plateNumber, String brandModel, String type, int capacity, double pricePerDay, String status) {
        this.id = id;
        this.plateNumber = plateNumber;
        this.brandModel = brandModel;
        this.type = type;
        this.capacity = capacity;
        this.pricePerDay = pricePerDay;
        this.status = status;
    }

    public Vehicle(String plateNumber, String brandModel, String type, int capacity, double pricePerDay, String status) {
        this.plateNumber = plateNumber;
        this.brandModel = brandModel;
        this.type = type;
        this.capacity = capacity;
        this.pricePerDay = pricePerDay;
        this.status = status;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getPlateNumber() { return plateNumber; }
    public void setPlateNumber(String plateNumber) { this.plateNumber = plateNumber; }

    public String getBrandModel() { return brandModel; }
    public void setBrandModel(String brandModel) { this.brandModel = brandModel; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public int getCapacity() { return capacity; }
    public void setCapacity(int capacity) { this.capacity = capacity; }

    public double getPricePerDay() { return pricePerDay; }
    public void setPricePerDay(double pricePerDay) { this.pricePerDay = pricePerDay; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}