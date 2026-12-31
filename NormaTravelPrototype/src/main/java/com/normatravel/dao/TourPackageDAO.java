package com.normatravel.dao;

import com.normatravel.model.TourPackage;
import com.normatravel.util.DBConnection;
import java.sql.*;
import java.util.*;

public class TourPackageDAO {
    public List<TourPackage> getAllTours() {
        List<TourPackage> list = new ArrayList<>();
        String sql = "SELECT * FROM tour_package ORDER BY packageID DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new TourPackage(
                    rs.getInt("packageID"), rs.getString("title"),
                    rs.getString("destination"), rs.getString("duration"),
                    rs.getDouble("pricePerPax"), rs.getString("status")
                ));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public void insertTour(TourPackage t) throws SQLException {
        String sql = "INSERT INTO tour_package (title, destination, duration, pricePerPax, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getTitle());
            ps.setString(2, t.getDestination());
            ps.setString(3, t.getDuration());
            ps.setDouble(4, t.getPricePerPax());
            ps.setString(5, t.getStatus());
            ps.executeUpdate();
        }
    }

    public void deleteTour(int id) throws SQLException {
        String sql = "DELETE FROM tour_package WHERE packageID = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}