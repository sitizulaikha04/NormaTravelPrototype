package com.normatravel.dao;

import com.normatravel.model.Vehicle;
import com.normatravel.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VehicleDAO {

    private static final String SELECT_ALL_VEHICLES = "SELECT * FROM vehicle ORDER BY vehicleID DESC";
    private static final String SELECT_VEHICLE_BY_ID = "SELECT * FROM vehicle WHERE vehicleID = ?";
    private static final String INSERT_VEHICLE = "INSERT INTO vehicle (plateNumber, model, category, capacity, dailyRate, status) VALUES (?, ?, ?, ?, ?, ?)";
    private static final String UPDATE_VEHICLE = "UPDATE vehicle SET plateNumber = ?, model = ?, category = ?, capacity = ?, dailyRate = ?, status = ? WHERE vehicleID = ?";
    private static final String DELETE_VEHICLE = "DELETE FROM vehicle WHERE vehicleID = ?";

    public List<Vehicle> getAllVehicles() {
        List<Vehicle> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_ALL_VEHICLES);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Vehicle(
                    rs.getInt("vehicleID"),
                    rs.getString("plateNumber"),
                    rs.getString("model"),
                    rs.getString("category"),
                    rs.getInt("capacity"),
                    rs.getDouble("dailyRate"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Vehicle getVehicleById(int id) {
        Vehicle v = null;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(SELECT_VEHICLE_BY_ID)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    v = new Vehicle(
                        rs.getInt("vehicleID"),
                        rs.getString("plateNumber"),
                        rs.getString("model"),
                        rs.getString("category"),
                        rs.getInt("capacity"),
                        rs.getDouble("dailyRate"),
                        rs.getString("status")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return v;
    }

    public void insertVehicle(Vehicle v) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_VEHICLE)) {
            ps.setString(1, v.getPlateNumber());
            ps.setString(2, v.getBrandModel());
            ps.setString(3, v.getType());
            ps.setInt(4, v.getCapacity());
            ps.setDouble(5, v.getPricePerDay());
            ps.setString(6, v.getStatus());
            ps.executeUpdate();
        }
    }

    public void updateVehicle(Vehicle v) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(UPDATE_VEHICLE)) {
            ps.setString(1, v.getPlateNumber());
            ps.setString(2, v.getBrandModel());
            ps.setString(3, v.getType());
            ps.setInt(4, v.getCapacity());
            ps.setDouble(5, v.getPricePerDay());
            ps.setString(6, v.getStatus());
            ps.setInt(7, v.getId());
            ps.executeUpdate();
        }
    }

    public void deleteVehicle(int id) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(DELETE_VEHICLE)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}