<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.ReservationDAO" %>
<%@ page import = "com.model.Reservation"%>
<%@ page import = "java.util.List"%>




<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Reservation</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
     <%
        List<Reservation> reservations = new ReservationDAO().getAllReservations();
    %>
    <form action="update_reservation_processing.jsp" method = "post">
        Reservation:   <select id="booking_number" name="booking_number" required>
                            <option value="" disabled selected>-- Select Reservation --</option>
                            <% for (Reservation r : reservations) { %>
                            <option value="<%= r.getbooking_number() %>">
                                #<%= r.getbooking_number() %> - Customer <%= r.getcustomer_id() %>
                                - <%= r.getflight_code() %> - Seat <%= r.getseat_code() %>
                                (<%= r.getpayment_status() %>, <%= r.getbooking_status() %>)
                            </option>
                            <% } %>
                        </select><br>
        New Seat Code:  <input type="text" id="seat_code" name="seat_code" maxlength="3" required>
                        <small>(ignored when cancelling)</small><br>

        Travel Class:   <select id="travel_class" name="travel_class" required>
                            <option value="" disabled selected>-- Travel Class --</option>
                            <option value="Economy">Economy</option>
                            <option value="Business">Business</option>
                            <option value="First">First Class</option>
                        </select>
                        <small>(ignored when cancelling; can't change once Paid)</small><br>

        Payment Status: <select id="payment_status" name="payment_status" required>
                            <option value="" disabled selected>-- Payment Status --</option>
                            <option value="Pending">Pending</option>
                            <option value="Paid">Paid</option>
                        </select>
                        <small>(set automatically when cancelling)</small><br>

        Booking Status: <select id="booking_status" name="booking_status" required>
                            <option value="" disabled selected>-- Booking Status --</option>
                            <option value="Confirmed">Confirmed</option>
                            <option value="Cancelled">Cancelled</option>
                        </select><br>

        <input type="submit" value="Update Reservation">
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation</button>
    </form>
</body>
</html>