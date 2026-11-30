package com.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Types;
import java.util.ArrayList;
import java.util.Properties;
import java.io.InputStream;
import java.io.IOException;

public class Airline {

    // Fields matching AIRLINE table
    public String airline_code;
    public String airline_name;
    public String continent;
    public String contact_no;
    public String support_email;
    public Integer fleet_size;
    public String status;

    // Lists for Airline queries
    public ArrayList<String> airline_codeList = new ArrayList<>();
    public ArrayList<String> airline_nameList = new ArrayList<>();
    public ArrayList<String> continentList = new ArrayList<>();
    public ArrayList<String> contact_noList = new ArrayList<>();
    public ArrayList<String> support_emailList = new ArrayList<>();
    public ArrayList<Integer> fleet_sizeList = new ArrayList<>();
    public ArrayList<String> statusList = new ArrayList<>();

    // Lists for Revenue Summary Report rows
    public ArrayList<String> reportMonthList = new ArrayList<>();
    public ArrayList<String> reportTravelClassList = new ArrayList<>();
    public ArrayList<Double> reportClassRevenueList = new ArrayList<>();
    public ArrayList<Double> reportMonthlyTotalList = new ArrayList<>();

    private static Properties props = new Properties();

    static {
        try (InputStream input = Airline.class.getClassLoader().getResourceAsStream("db.properties")) {
            if (input == null) {
                throw new IOException("Database Connection: Not Found (url, username, password)");
            }
            props.load(input);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public Airline() {
    }

    public Airline(String airline_code, String airline_name, String continent,
                   String contact_no, String support_email, Integer fleet_size,
                   String status) {
        this.airline_code = airline_code;
        this.airline_name = airline_name;
        this.continent = continent;
        this.contact_no = contact_no;
        this.support_email = support_email;
        this.fleet_size = fleet_size;
        this.status = status;
    }

    private Connection getConnection() throws Exception {
        return DriverManager.getConnection(
            props.getProperty("db.url"),
            props.getProperty("db.username"),
            props.getProperty("db.password")
        );
    }

    // Create / Record Airline
    public int record_airline() {
        String sql = "INSERT INTO AIRLINE (airline_code, airline_name, continent, contact_no, support_email, fleet_size, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, airline_code);
            pstmt.setString(2, airline_name);
            pstmt.setString(3, continent);
            pstmt.setString(4, contact_no);
            pstmt.setString(5, support_email);

            if (fleet_size == null) {
                pstmt.setNull(6, Types.INTEGER);
            } else {
                pstmt.setInt(6, fleet_size);
            }

            pstmt.setString(7, (status == null || status.isEmpty()) ? "Active" : status);
            pstmt.executeUpdate();
            return 1;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    // View Airlines by Continent
    public int get_airlines_by_continent(String targetContinent) {
        airline_codeList.clear();
        airline_nameList.clear();
        continentList.clear();
        contact_noList.clear();
        support_emailList.clear();
        fleet_sizeList.clear();
        statusList.clear();

        String sql = "SELECT airline_code, airline_name, continent, contact_no, support_email, fleet_size, status " +
                     "FROM AIRLINE WHERE continent = ? ORDER BY airline_name";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, targetContinent);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    airline_codeList.add(rs.getString("airline_code"));
                    airline_nameList.add(rs.getString("airline_name"));
                    continentList.add(rs.getString("continent"));
                    contact_noList.add(rs.getString("contact_no"));
                    support_emailList.add(rs.getString("support_email"));

                    int fleetVal = rs.getInt("fleet_size");
                    fleet_sizeList.add(rs.wasNull() ? null : fleetVal);

                    statusList.add(rs.getString("status"));
                }
            }
            return 1;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    // Update Airline
    public int update_airline() {
        String sql = "UPDATE AIRLINE SET airline_name = ?, continent = ?, contact_no = ?, support_email = ?, fleet_size = ?, status = ? " +
                     "WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, airline_name);
            pstmt.setString(2, continent);
            pstmt.setString(3, contact_no);
            pstmt.setString(4, support_email);

            if (fleet_size == null) {
                pstmt.setNull(5, Types.INTEGER);
            } else {
                pstmt.setInt(5, fleet_size);
            }

            pstmt.setString(6, status);
            pstmt.setString(7, airline_code);
            pstmt.executeUpdate();
            return 1;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    // Delete Airline
    public int delete_airline() {
        String sql = "DELETE FROM AIRLINE WHERE airline_code = ?";
        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, airline_code);
            pstmt.executeUpdate();
            return 1;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    // Revenue Summary Report: per travel class + monthly overall total
    public int generate_revenue_summary(String monthYearFilter) {
        reportMonthList.clear();
        reportTravelClassList.clear();
        reportClassRevenueList.clear();
        reportMonthlyTotalList.clear();

        boolean hasMonthFilter = monthYearFilter != null && !monthYearFilter.trim().isEmpty();

        String sql = "SELECT " +
                     "    DATE_FORMAT(booking_date, '%Y-%m') AS month_year, " +
                     "    travel_class, " +
                     "    SUM(cost) AS class_revenue, " +
                     "    SUM(SUM(cost)) OVER (PARTITION BY DATE_FORMAT(booking_date, '%Y-%m')) AS monthly_overall_total " +
                     "FROM reservation " +
                     "WHERE payment_status = 'Paid' AND booking_status = 'Confirmed' " +
                     (hasMonthFilter ? "AND DATE_FORMAT(booking_date, '%Y-%m') = ? " : "") +
                     "GROUP BY DATE_FORMAT(booking_date, '%Y-%m'), travel_class " +
                     "ORDER BY month_year, travel_class";

        try (Connection conn = getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            if (hasMonthFilter) {
                pstmt.setString(1, monthYearFilter.trim());
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    reportMonthList.add(rs.getString("month_year"));
                    reportTravelClassList.add(rs.getString("travel_class"));
                    reportClassRevenueList.add(rs.getDouble("class_revenue"));
                    reportMonthlyTotalList.add(rs.getDouble("monthly_overall_total"));
                }
            }
            return 1;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return 0;
        }
    }

    public static void main(String[] args) {
        Airline a = new Airline();
        if (a.get_airlines_by_continent("Asia") == 1) {
            for (int i = 0; i < a.airline_codeList.size(); i++) {
                System.out.println(
                    a.airline_codeList.get(i) + " | " +
                    a.airline_nameList.get(i) + " | " +
                    a.fleet_sizeList.get(i) + " | " +
                    a.statusList.get(i)
                );
            }
        }
        if (a.generate_revenue_summary(null) == 1) {
            for (int i = 0; i < a.reportMonthList.size(); i++) {
                System.out.println(
                    a.reportMonthList.get(i) + " | " +
                    a.reportTravelClassList.get(i) + " | Class: " +
                    a.reportClassRevenueList.get(i) + " | Month Total: " +
                    a.reportMonthlyTotalList.get(i)
                );
            }
        }
    }
}
