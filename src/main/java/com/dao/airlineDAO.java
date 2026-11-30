package com.dao;

import com.model.Airline;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

public class AirlineDAO {

    private static final Properties PROPS = new Properties();

    static {
        try (InputStream input = AirlineDAO.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (input != null) {
                PROPS.load(input);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
            PROPS.getProperty("db.url"),
            PROPS.getProperty("db.username"),
            PROPS.getProperty("db.password")
        );
    }

    public int addAirline(Airline a) throws SQLException {
        String sql = "INSERT INTO AIRLINE (airline_code, airline_name, continent, contact_no, support_email, fleet_size, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, a.airline_code);
            pstmt.setString(2, a.airline_name);
            pstmt.setString(3, a.continent);
            pstmt.setString(4, a.contact_no);
            pstmt.setString(5, a.support_email);

            if (a.fleet_size == null) {
                pstmt.setNull(6, Types.INTEGER);
            } else {
                pstmt.setInt(6, a.fleet_size);
            }

            pstmt.setString(7, (a.status == null || a.status.isEmpty()) ? "Active" : a.status);
            return pstmt.executeUpdate();
        }
    }

    public Airline getAirlineByCode(String airline_code) throws SQLException {
        String sql = "SELECT airline_code, airline_name, continent, contact_no, support_email, fleet_size, status "
                   + "FROM AIRLINE WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, airline_code);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
                return null;
            }
        }
    }

    public boolean updateAirline(Airline a) throws SQLException {
        String sql = "UPDATE AIRLINE SET airline_name = ?, continent = ?, contact_no = ?, "
                   + "support_email = ?, fleet_size = ?, status = ? WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, a.airline_name);
            pstmt.setString(2, a.continent);
            pstmt.setString(3, a.contact_no);
            pstmt.setString(4, a.support_email);

            if (a.fleet_size == null) {
                pstmt.setNull(5, Types.INTEGER);
            } else {
                pstmt.setInt(5, a.fleet_size);
            }

            pstmt.setString(6, a.status);
            pstmt.setString(7, a.airline_code);
            return pstmt.executeUpdate() > 0;
        }
    }

    public boolean deleteAirline(String airline_code) throws SQLException {
        String sql = "DELETE FROM AIRLINE WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, airline_code);
            return pstmt.executeUpdate() > 0;
        }
    }

    public List<Airline> getAllAirlines() throws SQLException {
        String sql = "SELECT airline_code, airline_name, continent, contact_no, support_email, fleet_size, status "
                   + "FROM AIRLINE ORDER BY airline_name";
        List<Airline> list = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    public List<Airline> getAirlinesByContinent(String continent) throws SQLException {
        if (continent == null || continent.trim().isEmpty() || "All".equalsIgnoreCase(continent.trim())) {
            return getAllAirlines();
        }
        String sql = "SELECT airline_code, airline_name, continent, contact_no, support_email, fleet_size, status "
                   + "FROM AIRLINE WHERE continent = ? ORDER BY airline_name";
        List<Airline> list = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, continent.trim());
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    private Airline mapRow(ResultSet rs) throws SQLException {
        Airline a = new Airline();
        a.airline_code = rs.getString("airline_code");
        a.airline_name = rs.getString("airline_name");
        a.continent = rs.getString("continent");
        a.contact_no = rs.getString("contact_no");
        a.support_email = rs.getString("support_email");

        int rawFleet = rs.getInt("fleet_size");
        a.fleet_size = rs.wasNull() ? null : rawFleet;

        a.status = rs.getString("status");
        return a;
    }
}
