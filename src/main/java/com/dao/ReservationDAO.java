package com.dao;

import com.model.Reservation;
import com.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    private static final String DEFAULT_PAYMENT_STATUS = "Pending";
    private static final String DEFAULT_BOOKING_STATUS = "Confirmed";

    // Add a reservation.
    // Returns:  1 = success (r gets its booking_number, cost and statuses filled in)
    //          -1 = customer not found
    //          -2 = flight not found, or not open for booking (must be Scheduled or Delayed)
    //          -3 = flight is full
    //          -4 = seat already taken on that flight
    //          -5 = invalid or missing input
    // Database problems are thrown as SQLException.
    public int addReservation(Reservation r) throws SQLException {

        // basic input checks
        if (r.getcustomer_id() <= 0
                || r.getflight_code() == null || r.getflight_code().trim().isEmpty()
                || r.getseat_code() == null || r.getseat_code().trim().isEmpty()
                || r.getseat_code().trim().length() > 3
                || r.gettravel_class() == null) {
            return -5;
        }

        String flightCode = r.getflight_code().trim().toUpperCase();
        String seatCode = r.getseat_code().trim().toUpperCase();   // "12a" and "12A" are the same seat

        // a new reservation can only start as Paid or Pending
        String payStatus = (r.getpayment_status() == null || r.getpayment_status().isEmpty())
                ? DEFAULT_PAYMENT_STATUS : r.getpayment_status();
        if (!payStatus.equals("Paid") && !payStatus.equals("Pending")) {
            return -5;
        }

        String customerSql = "SELECT 1 FROM CUSTOMER WHERE customer_id = ?";
        String flightSql   = "SELECT base_fare, capacity FROM FLIGHT "
                           + "WHERE flight_code = ? AND status IN ('Scheduled', 'Delayed')";
        String countSql    = "SELECT COUNT(*) FROM RESERVATION "
                           + "WHERE flight_code = ? AND booking_status = 'Confirmed'";
        String seatSql     = "SELECT COUNT(*) FROM RESERVATION "
                           + "WHERE flight_code = ? AND seat_code = ? AND booking_status = 'Confirmed'";
        String insertSql   = "INSERT INTO RESERVATION "
                           + "(customer_id, flight_code, seat_code, travel_class, cost, payment_status, booking_status) "
                           + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection()) {

            // check if the customer exists
            try (PreparedStatement pstmt = conn.prepareStatement(customerSql)) {
                pstmt.setInt(1, r.getcustomer_id());
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (!rs.next()) return -1;
                }
            }

            // check if the flight exists and either scheduled or delayed
            double baseFare;
            int capacity;
            try (PreparedStatement pstmt = conn.prepareStatement(flightSql)) {
                pstmt.setString(1, flightCode);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (!rs.next()) return -2;
                    baseFare = rs.getDouble("base_fare");
                    capacity = rs.getInt("capacity");
                }
            }

            // check if the flight still has room
            try (PreparedStatement pstmt = conn.prepareStatement(countSql)) {
                pstmt.setString(1, flightCode);
                try (ResultSet rs = pstmt.executeQuery()) {
                    rs.next();
                    if (rs.getInt(1) >= capacity) return -3;
                }
            }

            // check if the seat is available in the flight
            try (PreparedStatement pstmt = conn.prepareStatement(seatSql)) {
                pstmt.setString(1, flightCode);
                pstmt.setString(2, seatCode);
                try (ResultSet rs = pstmt.executeQuery()) {
                    rs.next();
                    if (rs.getInt(1) > 0) return -4;
                }
            }

            // compute the cost and insert (booking_date is filled in by the table default)
            double computedCost = Math.round(baseFare * multiplierFor(r.gettravel_class()) * 100.0) / 100.0;

            int newBookingNumber = 0;
            try (PreparedStatement pstmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
                pstmt.setInt(1, r.getcustomer_id());
                pstmt.setString(2, flightCode);
                pstmt.setString(3, seatCode);
                pstmt.setString(4, r.gettravel_class());
                pstmt.setDouble(5, computedCost);
                pstmt.setString(6, payStatus);
                pstmt.setString(7, DEFAULT_BOOKING_STATUS);
                pstmt.executeUpdate();

                try (ResultSet keys = pstmt.getGeneratedKeys()) {
                    if (keys.next()) newBookingNumber = keys.getInt(1);
                }
            }

            // keep the object in sync so the JSP can show a confirmation
            r.setbooking_number(newBookingNumber);
            r.setflight_code(flightCode);
            r.setseat_code(seatCode);
            r.setcost(computedCost);
            r.setpayment_status(payStatus);
            r.setbooking_status(DEFAULT_BOOKING_STATUS);
            return 1;
        }
    }

    // View all reservations
    public List<Reservation> getAllReservations() throws SQLException {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM RESERVATION ORDER BY booking_number";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    // View reservations with a filter: payment status (Paid, Pending or Refunded)
    public List<Reservation> getReservationsByPaymentStatus(String payment_status) throws SQLException {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT * FROM RESERVATION WHERE payment_status = ? ORDER BY booking_number";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, payment_status);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        }
        return list;
    }

    // Returns the reservation with this booking number, or null if it doesn't exist
    public Reservation getReservationByBookingNumber(int booking_number) throws SQLException {
        String sql = "SELECT * FROM RESERVATION WHERE booking_number = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, booking_number);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
                return null;
            }
        }
    }

    // Update a reservation's seat, travel class, payment status and booking status.
    //
    // Rules:
    //  - A Cancelled booking can't be changed at all (no reconfirming, no seat/class/status changes).
    //  - Cancelling a booking: a Paid booking becomes Refunded, a Pending one stays Pending
    //    (the payment_status sent by the caller is ignored). Seat and class are left as they were.
    //  - On a Confirmed booking, payment can only go Pending -> Paid (or stay the same).
    //    Paid can't go back to Pending, and Refunded only happens by cancelling.
    //  - If the travel class changes, the cost is recalculated from the flight's base fare.
    //  - The class can't be changed once the booking is Paid (its cost is locked after payment).
    //    A Pending booking can change class and become Paid in the same update.
    //  - Seat or class can only change while the flight is Scheduled or Delayed.
    //
    // Returns:  1 = updated (r is filled with the final seat, class, cost and statuses)
    //          -1 = booking not found
    //          -2 = flight is not open (seat or class can only change on a Scheduled or Delayed flight)
    //          -4 = that seat is already taken on this flight
    //          -5 = invalid or missing input
    //          -6 = payment status can't change that way (Paid can't go back to Pending)
    //          -7 = a Cancelled reservation can't be edited
    //          -8 = the class can't be changed after payment
    // Database problems are thrown as SQLException.
    public int updateReservation(Reservation r) throws SQLException {
        String pay  = r.getpayment_status();
        String book = r.getbooking_status();
        String cls  = r.gettravel_class();
        String seatIn = r.getseat_code();

        // only allow values the table accepts
        if (r.getbooking_number() <= 0 || book == null || cls == null
                || seatIn == null || seatIn.trim().isEmpty() || seatIn.trim().length() > 3
                || !(book.equals("Confirmed") || book.equals("Cancelled"))
                || multiplierFor(cls) == 0) {
            return -5;
        }
        boolean cancelling = book.equals("Cancelled");

        // the payment status only matters when the booking stays Confirmed
        if (!cancelling && (pay == null || !(pay.equals("Paid") || pay.equals("Pending")))) {
            return -5;
        }
        String newSeat = seatIn.trim().toUpperCase();

        Reservation existing = getReservationByBookingNumber(r.getbooking_number());
        if (existing == null) return -1;
        if (existing.getbooking_status().equals("Cancelled")) return -7;   // cancelled bookings are locked

        // work out the final payment status
        String finalPay;
        if (cancelling) {
            // Paid -> Refunded, Pending stays Pending
            finalPay = existing.getpayment_status().equals("Paid") ? "Refunded" : existing.getpayment_status();
        } else {
            // Pending -> Paid, or no change; Paid can't go back to Pending
            if (existing.getpayment_status().equals("Paid") && pay.equals("Pending")) return -6;
            finalPay = pay;
        }

        boolean seatChanged  = !newSeat.equals(existing.getseat_code());
        boolean classChanged = !cls.equals(existing.gettravel_class());

        // once a booking is Paid its class (and so its cost) is locked; cancel and rebook instead
        if (!cancelling && classChanged && existing.getpayment_status().equals("Paid")) return -8;

        // unless it is being cancelled, the seat and class may change; otherwise they stay as they were
        String finalSeat  = existing.getseat_code();
        String finalClass = existing.gettravel_class();
        double finalCost  = existing.getcost();

        String flightSql = "SELECT base_fare FROM FLIGHT "
                         + "WHERE flight_code = ? AND status IN ('Scheduled', 'Delayed')";
        String seatSql   = "SELECT COUNT(*) FROM RESERVATION "
                         + "WHERE flight_code = ? AND seat_code = ? AND booking_status = 'Confirmed' "
                         + "AND booking_number <> ?";
        String updateSql = "UPDATE RESERVATION SET seat_code = ?, travel_class = ?, cost = ?, "
                         + "payment_status = ?, booking_status = ? WHERE booking_number = ?";

        try (Connection conn = DBConnection.getConnection()) {

            if (!cancelling && (seatChanged || classChanged)) {

                // the flight must still be open for changes
                double baseFare;
                try (PreparedStatement pstmt = conn.prepareStatement(flightSql)) {
                    pstmt.setString(1, existing.getflight_code());
                    try (ResultSet rs = pstmt.executeQuery()) {
                        if (!rs.next()) return -2;
                        baseFare = rs.getDouble("base_fare");
                    }
                }

                // the new seat must be free (ignoring this reservation's own seat)
                if (seatChanged) {
                    try (PreparedStatement pstmt = conn.prepareStatement(seatSql)) {
                        pstmt.setString(1, existing.getflight_code());
                        pstmt.setString(2, newSeat);
                        pstmt.setInt(3, existing.getbooking_number());
                        try (ResultSet rs = pstmt.executeQuery()) {
                            rs.next();
                            if (rs.getInt(1) > 0) return -4;
                        }
                    }
                    finalSeat = newSeat;
                }

                // a new class means a new price, based on the flight's current base fare
                if (classChanged) {
                    finalClass = cls;
                    finalCost = Math.round(baseFare * multiplierFor(cls) * 100.0) / 100.0;
                }
            }

            try (PreparedStatement pstmt = conn.prepareStatement(updateSql)) {
                pstmt.setString(1, finalSeat);
                pstmt.setString(2, finalClass);
                pstmt.setDouble(3, finalCost);
                pstmt.setString(4, finalPay);
                pstmt.setString(5, book);
                pstmt.setInt(6, existing.getbooking_number());
                if (pstmt.executeUpdate() == 0) return -1;
            }

            // keep the object in sync so the JSP can show a confirmation
            r.setseat_code(finalSeat);
            r.settravel_class(finalClass);
            r.setcost(finalCost);
            r.setpayment_status(finalPay);
            r.setbooking_status(book);
            return 1;
        }
    }

    // Delete a reservation. Returns true if a row was deleted, false if no such booking.
    public boolean deleteReservation(int booking_number) throws SQLException {
        String sql = "DELETE FROM RESERVATION WHERE booking_number = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, booking_number);
            return pstmt.executeUpdate() > 0;
        }
    }

    // price multiplier by class; returns 0 for an unknown class
    private double multiplierFor(String travel_class) {
        if (travel_class == null) return 0;
        switch (travel_class) {
            case "Economy":  return 1.0;
            case "Business": return 1.5;
            case "First":    return 2.0;
            default:         return 0;
        }
    }

    private Reservation mapRow(ResultSet rs) throws SQLException {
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

    // test helper: builds a Reservation holding the values for an update
    private static Reservation edit(int number, String seat, String cls, String pay, String book) {
        Reservation u = new Reservation();
        u.setbooking_number(number);
        u.setseat_code(seat);
        u.settravel_class(cls);
        u.setpayment_status(pay);
        u.setbooking_status(book);
        return u;
    }

    // Test. Expected values assume the original 34 dummy reservations are in the table.
    public static void main(String[] args) throws Exception {
        ReservationDAO dao = new ReservationDAO();

        System.out.println("All:      " + dao.getAllReservations().size() + " (expected 34)");
        System.out.println("Paid:     " + dao.getReservationsByPaymentStatus("Paid").size() + " (expected 22)");
        System.out.println("Pending:  " + dao.getReservationsByPaymentStatus("Pending").size() + " (expected 7)");
        System.out.println("Refunded: " + dao.getReservationsByPaymentStatus("Refunded").size() + " (expected 5)");

        // add a booking
        Reservation r = new Reservation();
        r.setcustomer_id(1);
        r.setflight_code("PR-8709");
        r.setseat_code("30A");
        r.settravel_class("Economy");
        System.out.println("Add:      " + dao.addReservation(r) + " (expected 1), booking "
                + r.getbooking_number() + ", cost " + r.getcost() + " (expected 2100.0)");

        // same seat again
        Reservation dup = new Reservation();
        dup.setcustomer_id(3);
        dup.setflight_code("PR-8709");
        dup.setseat_code("30A");
        dup.settravel_class("Economy");
        System.out.println("Same seat: " + dao.addReservation(dup) + " (expected -4)");

        // unknown customer
        Reservation bad = new Reservation();
        bad.setcustomer_id(999);
        bad.setflight_code("PR-8709");
        bad.setseat_code("30B");
        bad.settravel_class("Economy");
        System.out.println("Bad customer: " + dao.addReservation(bad) + " (expected -1)");

        // update tests, using the test booking made above (customer 1, PR-8709, seat 30A, Economy, Pending, Confirmed)
        int n = r.getbooking_number();
        System.out.println("Update seat:        " + dao.updateReservation(edit(n, "30B", "Economy", "Pending", "Confirmed")) + " (expected 1)");
        System.out.println("Update class:       " + dao.updateReservation(edit(n, "30B", "Business", "Pending", "Confirmed")) + " (expected 1)");
        Reservation after = dao.getReservationByBookingNumber(n);
        System.out.println("  now: seat " + after.getseat_code() + ", class " + after.gettravel_class()
                + ", cost " + after.getcost() + " (expected 30B, Business, 3150.0)");
        System.out.println("Seat taken:         " + dao.updateReservation(edit(n, "12A", "Business", "Pending", "Confirmed")) + " (expected -4)");
        System.out.println("Refunded, Confirmed: " + dao.updateReservation(edit(n, "30B", "Business", "Refunded", "Confirmed")) + " (expected -5)");
        System.out.println("Bad class:          " + dao.updateReservation(edit(n, "30B", "Luxury", "Pending", "Confirmed")) + " (expected -5)");
        System.out.println("Pending -> Paid:    " + dao.updateReservation(edit(n, "30B", "Business", "Paid", "Confirmed")) + " (expected 1)");
        System.out.println("Class after paid:   " + dao.updateReservation(edit(n, "30B", "First", "Paid", "Confirmed")) + " (expected -8)");
        System.out.println("Paid -> Pending:    " + dao.updateReservation(edit(n, "30B", "Business", "Pending", "Confirmed")) + " (expected -6)");
        System.out.println("Cancel (was Paid):  " + dao.updateReservation(edit(n, "30B", "Business", "Pending", "Cancelled")) + " (expected 1)");
        after = dao.getReservationByBookingNumber(n);
        System.out.println("  now: " + after.getbooking_status() + ", " + after.getpayment_status()
                + " (expected Cancelled, Refunded)");
        System.out.println("Edit cancelled:     " + dao.updateReservation(edit(n, "30B", "Business", "Pending", "Confirmed")) + " (expected -7)");
        System.out.println("Not found:          " + dao.updateReservation(edit(9999, "30B", "Business", "Pending", "Confirmed")) + " (expected -1)");

        // delete it again, then try to delete it twice
        System.out.println("Delete:       " + dao.deleteReservation(r.getbooking_number()) + " (expected true)");
        System.out.println("Delete again: " + dao.deleteReservation(r.getbooking_number()) + " (expected false)");

        System.out.println("Rows after cleanup: " + dao.getAllReservations().size() + " (expected 34)");
    }
}
