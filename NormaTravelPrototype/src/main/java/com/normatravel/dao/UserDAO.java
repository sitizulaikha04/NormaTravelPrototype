package com.normatravel.dao;

import com.normatravel.model.User;
import com.normatravel.util.DBConnection;
import java.sql.*;

public class UserDAO {
    public User login(String email, String password) {
        String sql = "SELECT userID, fullName, email, phone, role FROM users WHERE email = ? AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getInt("userID"), rs.getString("fullName"),
                        rs.getString("email"), rs.getString("phone"),
                        rs.getString("role")
                    );
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean registerCustomer(String fullName, String email, String password, String phone) {
        String sql = "INSERT INTO users (fullName, email, password, phone, role) VALUES (?, ?, ?, ?, 'customer')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, phone);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}