package com.dao;

import com.model.Customer;
import com.model.Flight;
import com.util.DBConnection;

import java.sql.*;
import java.util.*;
import java.time.*;

public class FlightDAO{
    
    public int record_flight(Flight f) throws SQLException
    {
        String sql = "INSERT INTO FLIGHT (flight_code, airline_code, origin, destination, departure, arrival, base_fare, capacity) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
            
            pstmt.setString(1, f.flight_code);
            pstmt.setString(2, f.flight_code.substring(0, 2));
            pstmt.setString(3, f.origin);
            pstmt.setString(4, f.destination);
            pstmt.setString(5, f.departure);
            pstmt.setString(6, f.arrival);
            pstmt.setDouble(7, f.base_fare);
            pstmt.setInt(8, f.capacity);

            pstmt.executeUpdate();

            return 1;
        } catch (Exception e)
        {
            e.printStackTrace();
            return 0;
        }
    }

    public int update_flight(Flight f) throws SQLException
    {
        String sql = null;

        if(f.arrival != null && f.status != null)
        {
            sql = "UPDATE FLIGHT SET arrival = ?, status = ? WHERE flight_code = ?";

        } else if (f.arrival == null) {
            sql = "UPDATE FLIGHT SET status = ? WHERE flight_code = ?";

        } else if (f.status == null) {
            sql = "UPDATE FLIGHT SET arrival = ? WHERE flight_code = ?";
        }
        

        if(sql != null)
        {
            try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){

            if(f.arrival != null && f.status != null)
            {
                pstmt.setString(1, f.arrival);
                pstmt.setString(2, f.status);
                pstmt.setString(3, f.flight_code);

            } else if (f.arrival == null) {
                pstmt.setString(1, f.status);
                pstmt.setString(2, f.flight_code);

            } else if (f.status == null) {
                pstmt.setString(1, f.arrival);
                pstmt.setString(2, f.flight_code);
            }

            pstmt.executeUpdate();

            return 1;
            } catch (Exception e)
            {
                e.printStackTrace();
                return 0;
            }
        } else
        {
            return -1;
        }
        
    }

    public int delete_flight(Flight f) throws SQLException
    {
        String sql = "DELETE FROM FLIGHT WHERE flight_code = ?";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
            
            pstmt.setString(1, f.flight_code);

            pstmt.executeUpdate();

            return 1;
        } catch (Exception e)
        {
            e.printStackTrace();
            return 0;
        }
    }

    public List<Flight> getFlightByStatus(String status) throws SQLException
    {
        List<Flight> list = new ArrayList<>();

        String sql = "SELECT * FROM FLIGHT WHERE status = ?";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setString(1, status);

                try(ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        list.add(mapRow(rs));
                    }
                }
            }
        return list;
    }

    public List<Flight> getSuccessfulFlightByMonth(String month_year) throws SQLException
    {
        List<Flight> list = new ArrayList<>();

        YearMonth month = YearMonth.parse(month_year);

        LocalDateTime start = month.atDay(1).atStartOfDay();
        LocalDateTime end = month.plusMonths(1).atDay(1).atStartOfDay();


        String sql = "SELECT * FROM FLIGHT WHERE departure >= ? AND departure < ? AND status = 'Completed'";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)){
                pstmt.setTimestamp(1, Timestamp.valueOf(start));
                pstmt.setTimestamp(2, Timestamp.valueOf(end));

                try(ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        list.add(mapRow(rs));
                    }
                }
            }
        return list;
    }

    private Flight mapRow(ResultSet rs) throws SQLException
    {
        Flight f = new Flight();
        f.setflight_code(rs.getString("flight_code"));
        f.setairline_code(rs.getString("airline_code"));
        f.setorigin(rs.getString("origin"));
        f.setdestination(rs.getString("destination"));
        f.setdeparture(rs.getString("departure"));
        f.setarrival(rs.getString("arrival"));
        f.setbase_fare(rs.getDouble("base_fare"));
        f.setstatus(rs.getString("status"));
        f.setcapacity(rs.getInt("capacity"));
            return f;
    }
    
    public List<Flight> getAllFlights() throws SQLException
    {
        List<Flight> list = new ArrayList<>();
        String sql = "SELECT * FROM FLIGHT";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery()){
                    while(rs.next()){
                        list.add(mapRow(rs));
                    }
            }
        return list;
    }
}