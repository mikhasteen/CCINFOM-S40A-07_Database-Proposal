package com.dao;

import com.model.ValueCustomerRow;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;

public class ReportDAO{

    public List<ValueCustomerRow> getValueCustomerReport(int year) throws SQLException{
        String sql = "SELECT a.airline_code, a.airline_name, c.customer_id," 
                     + "CONCAT(c.first_name, '' c.middle_name, '' c.last_name) AS full_name c.membership_status, COUNT(*) AS total_booking,"
                     + "SUM(r.cost) AS total_spent"
                     + "FROM reservation r"
                     + "JOIN flight f ON r.flight = f.flight_code "
                     + "JOIN airline a ON f.airline_code = a.airline_code "
                     + "JOIN customer c ON r.customer_id = c.customer_id "
                     + "WHERE YEAR(r.booking_date) = ? AND r.booking_status = 'Confirm' "
                     + "GROUP BY a.airline_code, a.airline_name, c.customer_id, full_name, c.membership_status "
                     + "ORDER BY a.airline_name, total_booking DESC, total+spend DESC ";
        List<ValueCustomerRow> list = new ArrayList<>(); 
        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setInt(1, year);

                try(ResultSet rs = pstmt.executeQuery()){
                    String previous_airline = "";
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
                        row.settotal_spent(rs.getBigDecimal("total_spend"));

                        String first = rs.getString("first_name");
                        String middle = rs.getString("middle_name");
                        String last = rs.getString("last_name");
                        String name = " ";

                        if(middle != null && !middle.isEmpty()){
                            name = first + " " + middle + " " + last;
                        }
                        row.setcustomer_name(name);

                        int count = row.gettotal_bookings();
                        if(!row.getairline_code().equals(previous_airline)){
                            position = 1;
                            rank = 1;
                        }
                        else{
                            position = position + 1;
                            if(count != previous_count){
                                rank = position; 
                            }
                        }
                        row.setrank(rank);

                        previous_airline = row.getairline_code();
                        previous_count = count;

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
}