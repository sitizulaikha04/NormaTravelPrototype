package com.normatravel.dao;

import com.normatravel.model.Booking;
import com.normatravel.util.DBConnection;
import java.sql.*;
import java.util.*;

public class BookingDAO {
    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT * FROM booking ORDER BY bookingID DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Booking getBookingById(int id) {
        String sql = "SELECT * FROM booking WHERE bookingID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public int insertBooking(Booking b) throws SQLException {
        String sql = "INSERT INTO booking (bookingRef, bookingType, itemID, itemName, plateOrDest, customerName, "
                   + "pickupLocation, pickupDate, returnLocation, returnDate, pax, totalAmount, status, "
                   + "drivingLicence, signatureName, fpxRefID) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, b.getBookingRef());
            ps.setString(2, b.getBookingType());
            ps.setInt(3, b.getItemID());
            ps.setString(4, b.getItemName());
            ps.setString(5, b.getPlateOrDest());
            ps.setString(6, b.getCustomerName());
            ps.setString(7, b.getPickupLocation());
            ps.setString(8, b.getPickupDate());
            ps.setString(9, b.getReturnLocation());
            ps.setString(10, b.getReturnDate());
            ps.setInt(11, b.getPax());
            ps.setDouble(12, b.getTotalAmount());
            ps.setString(13, b.getStatus());
            ps.setString(14, b.getDrivingLicence());
            ps.setString(15, b.getSignatureName());
            ps.setString(16, b.getFpxRefID());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        }
        return 0;
    }

    public void updatePayment(int bookingID, String status, String fpxRefID) throws SQLException {
        String sql = "UPDATE booking SET status = ?, fpxRefID = ? WHERE bookingID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, fpxRefID);
            ps.setInt(3, bookingID);
            ps.executeUpdate();
        }
    }

    public void updateStatus(int bookingID, String status) throws SQLException {
        String sql = "UPDATE booking SET status = ? WHERE bookingID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, bookingID);
            ps.executeUpdate();
        }
    }

    public void deleteBooking(int bookingID) throws SQLException {
        String sql = "DELETE FROM booking WHERE bookingID = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingID);
            ps.executeUpdate();
        }
    }

    private Booking mapRow(ResultSet rs) throws SQLException {
        return new Booking(
            rs.getInt("bookingID"), rs.getString("bookingRef"),
            rs.getString("bookingType"), rs.getInt("itemID"),
            rs.getString("itemName"), rs.getString("plateOrDest"),
            rs.getString("customerName"), rs.getString("pickupLocation"),
            rs.getString("pickupDate"), rs.getString("returnLocation"),
            rs.getString("returnDate"), rs.getInt("pax"),
            rs.getDouble("totalAmount"), rs.getString("status"),
            rs.getString("drivingLicence"), rs.getString("signatureName"),
            rs.getString("fpxRefID")
        );
    }
}