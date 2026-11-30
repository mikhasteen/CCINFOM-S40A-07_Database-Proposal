package com.dao;

import com.model.FlightOccupancy;
import com.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

// Flight Occupancy Report: list of flights, total seat capacity, and the percentage
// of booked seats per route, per month.
//
// Rules used by this report:
//  - A flight belongs to a month by its DEPARTURE date.
//  - A booked seat is a reservation with booking_status = 'Confirmed' (any payment status).
//  - Flights with status 'Cancelled' are left out (a cancelled flight has no real occupancy).
//    To include them, delete the "AND f.status <> 'Cancelled'" condition below.
//  - A route is the origin and destination pair (for example MNL -> CEB).
//  - A route's percentage is total booked seats / total capacity of all its flights that month
//    (NOT the average of the individual flight percentages).
//  - Flights with no bookings still appear, with 0%.
public class FlightOccupancyDAO {

    // One row per flight departing in the given month, ordered by route and departure.
    // Throws IllegalArgumentException for an invalid month or year.
    public List<FlightOccupancy> getFlightOccupancy(int year, int month) throws SQLException {
        if (month < 1 || month > 12 || year < 1900 || year > 2200) {
            throw new IllegalArgumentException("Invalid month or year");
        }

        // [start, end) covers the whole month
        LocalDate start = LocalDate.of(year, month, 1);
        LocalDate end = start.plusMonths(1);

        // The booking_status condition is in the ON clause (not WHERE) so that flights
        // with no Confirmed bookings are kept and show 0 booked seats.
        String sql = "SELECT f.flight_code, f.origin, f.destination, f.departure, f.capacity, "
                   + "COUNT(r.booking_number) AS booked_seats "
                   + "FROM FLIGHT f "
                   + "LEFT JOIN RESERVATION r "
                   + "ON r.flight_code = f.flight_code AND r.booking_status = 'Confirmed' "
                   + "WHERE f.departure >= ? AND f.departure < ? AND f.status <> 'Cancelled' "
                   + "GROUP BY f.flight_code, f.origin, f.destination, f.departure, f.capacity "
                   + "ORDER BY f.origin, f.destination, f.departure";

        List<FlightOccupancy> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setDate(1, java.sql.Date.valueOf(start));
            pstmt.setDate(2, java.sql.Date.valueOf(end));

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    FlightOccupancy row = new FlightOccupancy();
                    row.setflight_code(rs.getString("flight_code"));
                    row.setorigin(rs.getString("origin"));
                    row.setdestination(rs.getString("destination"));
                    row.setdeparture(rs.getString("departure"));
                    row.setcapacity(rs.getInt("capacity"));
                    row.setbooked_seats(rs.getInt("booked_seats"));
                    row.setoccupancy(percentage(row.getbooked_seats(), row.getcapacity()));
                    list.add(row);
                }
            }
        }
        return list;
    }

    // One summary row per route, built from the flight rows (no extra database query).
    // Capacity and booked seats are added up across the route's flights, and the
    // percentage is worked out from those totals.
    public List<FlightOccupancy> getRouteOccupancy(List<FlightOccupancy> flights) {
        Map<String, FlightOccupancy> routes = new LinkedHashMap<>();

        for (FlightOccupancy f : flights) {
            String key = f.getorigin() + "->" + f.getdestination();
            FlightOccupancy route = routes.get(key);

            if (route == null) {
                route = new FlightOccupancy();
                route.setorigin(f.getorigin());
                route.setdestination(f.getdestination());
                routes.put(key, route);
            }

            route.setflight_count(route.getflight_count() + 1);
            route.setcapacity(route.getcapacity() + f.getcapacity());
            route.setbooked_seats(route.getbooked_seats() + f.getbooked_seats());
        }

        for (FlightOccupancy route : routes.values()) {
            route.setoccupancy(percentage(route.getbooked_seats(), route.getcapacity()));
        }
        return new ArrayList<>(routes.values());
    }

    // booked / capacity as a percentage. The 100.0 makes it decimal math, not integer division.
    private static double percentage(int booked, int capacity) {
        return capacity > 0 ? booked * 100.0 / capacity : 0.0;
    }

    // Test. Expected values assume the original dummy data.
    public static void main(String[] args) throws Exception {
        FlightOccupancyDAO dao = new FlightOccupancyDAO();

        int[][] months = {{2026, 12}, {2027, 1}, {2026, 11}};
        int[] expectedFlights = {8, 2, 0};   // Dec 2026 leaves out the Cancelled flight Z2-5185, and includes PR-9818
        int[] expectedBooked  = {24, 5, 0};

        for (int i = 0; i < months.length; i++) {
            System.out.println("=== " + months[i][0] + "-" + months[i][1] + " ===");

            List<FlightOccupancy> flights = dao.getFlightOccupancy(months[i][0], months[i][1]);
            List<FlightOccupancy> routes = dao.getRouteOccupancy(flights);

            int booked = 0;
            for (FlightOccupancy f : flights) {
                booked += f.getbooked_seats();
                System.out.println(f.getorigin() + " -> " + f.getdestination() + " | "
                        + f.getflight_code() + " | " + f.getdeparture() + " | cap "
                        + f.getcapacity() + " | booked " + f.getbooked_seats() + " | "
                        + String.format("%.2f", f.getoccupancy()) + "%");
            }
            for (FlightOccupancy rt : routes) {
                System.out.println("ROUTE " + rt.getorigin() + " -> " + rt.getdestination()
                        + " | flights " + rt.getflight_count() + " | cap " + rt.getcapacity()
                        + " | booked " + rt.getbooked_seats() + " | "
                        + String.format("%.2f", rt.getoccupancy()) + "%");
            }

            System.out.println("Flights: " + flights.size() + " (expected " + expectedFlights[i]
                    + "), booked seats: " + booked + " (expected " + expectedBooked[i] + ")");
        }

        // an invalid month should be rejected
        try {
            dao.getFlightOccupancy(2026, 13);
            System.out.println("Month 13: no error (CHECK)");
        } catch (IllegalArgumentException e) {
            System.out.println("Month 13: rejected (PASS)");
        }
    }
}
