package com.dao;

import com.model.Airline;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

public class AirlineReportDAO {

    private static final Properties PROPS = new Properties();

    static {
        try (InputStream input = AirlineReportDAO.class.getClassLoader().getResourceAsStream("db.properties")) {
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

    public List<Airline> getAirlineReport(String month_year) throws SQLException {
        List<Airline> list = new ArrayList<>();

        String sql = "SELECT a.airline_code, a.airline_name, a.continent, a.contact_no, "
                   + "a.support_email, a.fleet_size, a.status "
                   + "FROM AIRLINE a "
                   + "JOIN FLIGHT f ON a.airline_code = f.airline_code "
                   + "JOIN RESERVATION r ON f.flight_code = r.flight_code "
                   + "WHERE r.booking_status = 'Confirmed' "
                   + "AND f.departure >= ? "
                   + "AND f.departure < ? "
                   + "GROUP BY a.airline_code, a.airline_name, a.continent, a.contact_no, "
                   + "a.support_email, a.fleet_size, a.status "
                   + "ORDER BY a.airline_name";

        YearMonth month = YearMonth.parse(month_year);
        LocalDateTime start = month.atDay(1).atStartOfDay();
        LocalDateTime end = month.plusMonths(1).atDay(1).atStartOfDay();

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setTimestamp(1, Timestamp.valueOf(start));
            pstmt.setTimestamp(2, Timestamp.valueOf(end));

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Airline a = new Airline();
                    a.airline_code = rs.getString("airline_code");
                    a.airline_name = rs.getString("airline_name");
                    a.continent = rs.getString("continent");
                    a.contact_no = rs.getString("contact_no");
                    a.support_email = rs.getString("support_email");

                    int rawFleet = rs.getInt("fleet_size");
                    a.fleet_size = rs.wasNull() ? null : rawFleet;

                    a.status = rs.getString("status");
                    list.add(a);
                }
            }
        }

        return list;
    }
}
