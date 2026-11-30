package com.dao;

import com.model.ValueCustomerRow;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;

public class ReportDAO{

    public List<ValueCustomerRow> getValueCustomerReport(int year, String airline_code) throws SQLException{

        String sql = """
                    SELECT a.airline_code, a.airline_name, c.customer_id, c.membership_status,
                        c.first_name, c.middle_name, c.last_name,
                        COUNT(*) AS total_bookings, SUM(r.cost) AS total_spent
                    FROM customer c
                    JOIN reservation r ON c.customer_id = r.customer_id
                    JOIN flight f ON f.flight_code = r.flight_code
                    JOIN airline a ON a.airline_code = f.airline_code
                    WHERE YEAR(r.booking_date) = ?
                        AND a.airline_code = ?
                        AND r.booking_status = 'Confirmed'
                    GROUP BY a.airline_code, a.airline_name, c.customer_id, c.membership_status,
                            c.first_name, c.middle_name, c.last_name
                    ORDER BY total_bookings DESC, total_spent DESC, c.last_name, c.first_name
                     """;

        List<ValueCustomerRow> list = new ArrayList<>(); 

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setInt(1, year);
                pstmt.setString(2, airline_code);

                try(ResultSet rs = pstmt.executeQuery()){
                    // String previous_airline = "";
                    int previous_count = -1;
                    int position = 0;
                    int rank = 0;

                    while(rs.next()){
                        ValueCustomerRow row = new ValueCustomerRow();
                        row.setairline_code(rs.getString("airline_code"));
                        row.setairline_name(rs.getString("airline_name"));
                        row.setcustomer_id(rs.getInt("customer_id"));
                        row.setmembership_status(rs.getString("membership_status"));
                        row.settotal_bookings(rs.getInt("total_bookings"));
                        row.settotal_spent(rs.getBigDecimal("total_spent"));

                        String first = rs.getString("first_name");
                        String middle = rs.getString("middle_name");
                        String last = rs.getString("last_name");
                        String name = " ";


                        // row.setcustomer_id(rs.getInt("customer_id"));
                        // row.setmembership_status(rs.getString("membership_status"));
                        // row.settotal_bookings(rs.getInt("total_bookings"));
                        // row.settotal_spent(rs.getBigDecimal("total_spent"));

                        // String first = rs.getString("first_name");
                        // String middle = rs.getString("middle_name");
                        // String last = rs.getString("last_name");
                        // String name = " ";

                        if(middle != null && !middle.isEmpty()){
                            name = first + " " + middle + " " + last;
                        } else if(middle == null || middle.isEmpty()){
                            name = first + " " + last;
                        }

                        row.setcustomer_name(name);

                        int count = row.gettotal_bookings();
                        position = position + 1;
                        if(count != previous_count){
                            rank = position;
                        }
                        row.setrank(rank);
                        previous_count = count;

                        // int count = row.gettotal_bookings();
                        // // if(!row.getairline_code().equals(previous_airline)){
                        // //     position = 1;
                        // //     rank = 1;
                        // // }
                        // // else{
                        // //     position = position + 1;
                        // //     if(count != previous_count){
                        // //         rank = position; 
                        // //     }
                        // // }
                        // row.setrank(rank);

                        // previous_airline = row.getairline_code();
                        // previous_count = count;

                        list.add(row);
                    }
                }
            }      
        return list;       
    }

    public List<Integer> getReportYears() throws SQLException{
        List<Integer> years = new ArrayList<>();
        String sql = "SELECT DISTINCT YEAR(booking_date) AS booking_year "
                     + "FROM reservation "
                     + "WHERE booking_status = 'Confirmed' "
                     + "ORDER BY booking_year DESC ";
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                ResultSet rs = pstmt.executeQuery();{
                    while(rs.next()){
                        years.add(rs.getInt("booking_year"));
                    }
                }
        return years;
            }
    }

    public List<String[]> getReportAirlines() throws SQLException{
        List<String[]> airlines = new ArrayList<>();
        String sql = "SELECT airline_code, airline_name FROM airline ORDER BY airline_name";
        
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                ResultSet rs = pstmt.executeQuery();{
                    while(rs.next()){
                        String[] airline = new String[2];
                        airline[0] = rs.getString("airline_code");
                        airline[1] = rs.getString("airline_name");
                        airlines.add(airline);
                    }
                }
            return airlines;
        }
    }
}