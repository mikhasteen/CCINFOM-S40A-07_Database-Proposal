package com.dao;

import com.model.Customer;
import com.model.Flight;
import com.model.Airline;
import com.model.Reservation;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;
import java.time.*;

public class AirlineReportDAO{
    
    public List<Airline> getAirlineReport(String month_year) throws SQLException
    {
        List<Airline> list = new ArrayList<>();

        String sql = """
                    SELECT a.airline_name, COUNT(DISTINCT f.flight_code) AS total_flights
                        FROM AIRLINE a
                        JOIN FLIGHT f on a.airline_code = f.airline_code
                        JOIN RESERVATION r on f.flight_code = r.flight_code
                        WHERE r.booking_status = 'Confirmed'
                        AND f.departure >= ?
                        AND f.departure < ?
                        GROUP BY a.airline_code, a.airline_name
                    """;

        YearMonth month = YearMonth.parse(month_year);

        LocalDateTime start = month.atDay(1).atStartOfDay();
        LocalDateTime end = month.plusMonths(1).atDay(1).atStartOfDay();

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement("SELECT airline_code FROM AIRLINE")){

                pstmt.setTimestamp(1, Timestamp.valueOf(start));
                pstmt.setTimestamp(2, Timestamp.valueOf(end));

                try(ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        // list.add(airlinemapRow(rs));
                    }
                }
            }

        return list;
    }

    // private Airline airlinemapRow(ResultSet rs) throws SQLException
    // {
    //     Airline a = new Airline();
    //     a.setflight_code(rs.getString("flight_code"));
    //     a.setairline_code(rs.getString("airline_code"));
    //     a.setorigin(rs.getString("origin"));
    //     a.setdestination(rs.getString("destination"));
    //     a.setdeparture(rs.getString("departure"));
    //     a.setarrival(rs.getString("arrival"));
    //     a.setbase_fare(rs.getDouble("base_fare"));
    //     a.setstatus(rs.getString("status"));
    //     a.setcapacity(rs.getInt("capacity"));
    //         return a;
    // }

    private Reservation reservationmapRow(ResultSet rs) throws SQLException
    {
        Reservation r = new Reservation();
        r.setbooking_number(rs.getInt("booking_number"));
        r.setcustomer_id(rs.getInt("customer_id"));
        r.setflight_code(rs.getString("flight_code"));
        r.setbooking_date(rs.getString("booking_date"));
        r.setseat_code(rs.getString("seat_code"));
        r.settravel_class(rs.getString("travel_class"));
        r.setcost(rs.getDouble("cost"));
        r.setpayment_status(rs.getString("payment_status"));
        r.setbooking_status(rs.getString("booking_status"));
            return r;
    }
}