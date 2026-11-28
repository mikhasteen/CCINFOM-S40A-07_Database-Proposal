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
    private static final String PROPERTIES_FILE = "db.properties";

    private Connection getConnection() throws SQLException {
        Properties props = new Properties();
        try (InputStream in = getClass().getClassLoader().getResourceAsStream(PROPERTIES_FILE)) {
            if (in == null) {
                throw new SQLException("Could not find " + PROPERTIES_FILE + " on classpath.");
            }
            props.load(in);
        } catch (IOException ex) {
            throw new SQLException("Failed to load " + PROPERTIES_FILE, ex);
        }

        String driver = props.getProperty("db.driver", "com.mysql.cj.jdbc.Driver");
        try {
            Class.forName(driver);
        } catch (ClassNotFoundException ex) {
            throw new SQLException("JDBC driver not found: " + driver, ex);
        }

        String url = props.getProperty("db.url");
        String user = props.getProperty("db.username");
        String password = props.getProperty("db.password");
        return DriverManager.getConnection(url, user, password);
    }

    public int addAirline(Airline airline) throws SQLException {
        String sql = "INSERT INTO AIRLINE (airline_code, airline_name, continent, contact_no, support_email, fleet_size, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, airline.getAirlineCode());
            ps.setString(2, airline.getAirlineName());
            ps.setString(3, airline.getContinent());
            ps.setString(4, airline.getContactNo());
            ps.setString(5, airline.getSupportEmail());
            if (airline.getFleetSize() == null) {
                ps.setNull(6, Types.INTEGER);
            } else {
                ps.setInt(6, airline.getFleetSize());
            }
            ps.setString(7, airline.getStatus());
            return ps.executeUpdate();
        }
    }

    public int updateAirline(Airline airline) throws SQLException {
        String sql = "UPDATE AIRLINE SET airline_name = ?, continent = ?, contact_no = ?, "
                   + "support_email = ?, fleet_size = ?, status = ? WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, airline.getAirlineName());
            ps.setString(2, airline.getContinent());
            ps.setString(3, airline.getContactNo());
            ps.setString(4, airline.getSupportEmail());
            if (airline.getFleetSize() == null) {
                ps.setNull(5, Types.INTEGER);
            } else {
                ps.setInt(5, airline.getFleetSize());
            }
            ps.setString(6, airline.getStatus());
            ps.setString(7, airline.getAirlineCode());
            return ps.executeUpdate();
        }
    }

    public int deleteAirline(String airlineCode) throws SQLException {
        String sql = "DELETE FROM AIRLINE WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, airlineCode);
            return ps.executeUpdate();
        }
    }

    public List<Airline> getAllAirlines() throws SQLException {
        String sql = "SELECT airline_code, airline_name, continent, contact_no, support_email, fleet_size, status "
                   + "FROM AIRLINE ORDER BY airline_code";
        List<Airline> list = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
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
                   + "FROM AIRLINE WHERE continent = ? ORDER BY airline_code";
        List<Airline> list = new ArrayList<>();
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, continent.trim());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    private Airline mapRow(ResultSet rs) throws SQLException {
        int rawFleet = rs.getInt("fleet_size");
        Integer fleetSize = rs.wasNull() ? null : rawFleet;
        return new Airline(
                rs.getString("airline_code"),
                rs.getString("airline_name"),
                rs.getString("continent"),
                rs.getString("contact_no"),
                rs.getString("support_email"),
                fleetSize,
                rs.getString("status")
        );
    }
}
