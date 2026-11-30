package com.dao;

import com.model.BookedFlightRow;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;
import java.time.*;

public class AirlineReportDAO{
    
    public List<BookedFlightRow> getAirlineReport(String month_year) throws SQLException
    {
        List<BookedFlightRow> list = new ArrayList<>();

        String sql = """
                    SELECT a.airline_code, a.airline_name, COUNT(r.flight_code) AS total_booked_flights
                        FROM AIRLINE a
                        LEFT JOIN FLIGHT f on a.airline_code = f.airline_code
                        LEFT JOIN RESERVATION r on f.flight_code = r.flight_code
                                                AND r.booking_status = 'Confirmed'
                                                AND r.booking_date >= ?
                                                AND r.booking_date < ?
                        GROUP BY a.airline_code, a.airline_name
                    """;

        YearMonth month = YearMonth.parse(month_year);

        LocalDateTime start = month.atDay(1).atStartOfDay();
        LocalDateTime end = month.plusMonths(1).atDay(1).atStartOfDay();

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){

                pstmt.setTimestamp(1, Timestamp.valueOf(start));
                pstmt.setTimestamp(2, Timestamp.valueOf(end));

                try(ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        BookedFlightRow row = new BookedFlightRow();

                        row.setairline_code(rs.getString("airline_code"));
                        row.setairline_name(rs.getString("airline_name"));
                        row.settotal_booked_flights(rs.getInt("total_booked_flights"));

                        list.add(row);
                    }
                }
            }

        return list;
    }
}