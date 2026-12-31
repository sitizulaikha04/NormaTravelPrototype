package com.normatravel.model;

public class Booking {
    private int bookingID;
    private String bookingRef;
    private String bookingType;
    private int itemID;
    private String itemName;
    private String plateOrDest;
    private String customerName;
    private String pickupLocation;
    private String pickupDate;
    private String returnLocation;
    private String returnDate;
    private int pax;
    private double totalAmount;
    private String status;
    private String drivingLicence;
    private String signatureName;
    private String fpxRefID;

    public Booking() {}

    public Booking(int bookingID, String bookingRef, String bookingType, int itemID, String itemName,
                   String plateOrDest, String customerName, String pickupLocation, String pickupDate,
                   String returnLocation, String returnDate, int pax, double totalAmount, String status,
                   String drivingLicence, String signatureName, String fpxRefID) {
        this.bookingID = bookingID;
        this.bookingRef = bookingRef;
        this.bookingType = bookingType;
        this.itemID = itemID;
        this.itemName = itemName;
        this.plateOrDest = plateOrDest;
        this.customerName = customerName;
        this.pickupLocation = pickupLocation;
        this.pickupDate = pickupDate;
        this.returnLocation = returnLocation;
        this.returnDate = returnDate;
        this.pax = pax;
        this.totalAmount = totalAmount;
        this.status = status;
        this.drivingLicence = drivingLicence;
        this.signatureName = signatureName;
        this.fpxRefID = fpxRefID;
    }

    public int getBookingID() { return bookingID; }
    public String getBookingRef() { return bookingRef; }
    public String getBookingType() { return bookingType; }
    public int getItemID() { return itemID; }
    public String getItemName() { return itemName; }
    public String getPlateOrDest() { return plateOrDest; }
    public String getCustomerName() { return customerName; }
    public String getPickupLocation() { return pickupLocation; }
    public String getPickupDate() { return pickupDate; }
    public String getReturnLocation() { return returnLocation; }
    public String getReturnDate() { return returnDate; }
    public int getPax() { return pax; }
    public double getTotalAmount() { return totalAmount; }
    public String getStatus() { return status; }
    public String getDrivingLicence() { return drivingLicence; }
    public String getSignatureName() { return signatureName; }
    public String getFpxRefID() { return fpxRefID; }
}