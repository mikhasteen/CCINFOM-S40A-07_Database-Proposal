<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.Reservation, com.dao.ReservationDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Record Reservation</title>
</head>
<body>
    <%
        int result = -5;
        Reservation r = new Reservation();

        try {
            String var_customer_id    = request.getParameter("customer_id");
            String var_flight_code    = request.getParameter("flight_code");
            String var_seat_code      = request.getParameter("seat_code");
            String var_travel_class   = request.getParameter("travel_class");
            String var_payment_status = request.getParameter("payment_status");

            if (var_customer_id != null && var_flight_code != null
                    && var_seat_code != null && var_travel_class != null) {
                r.setcustomer_id(Integer.parseInt(var_customer_id.trim()));
                r.setflight_code(var_flight_code);
                r.setseat_code(var_seat_code);
                r.settravel_class(var_travel_class);
                r.setpayment_status(var_payment_status);
                result = new ReservationDAO().addReservation(r);
            }
        } catch (NumberFormatException e) {
            result = -5;
        } catch (Exception e) {
            result = 0;               // database error: the details are in the server log
            e.printStackTrace();
        }

        if (result == 1) {
    %>
            <h1>Recording Reservation Successful</h1>
            <p>Booking Number: <%= r.getbooking_number() %></p>
            <p>Total Cost: <%= String.format("%.2f", r.getcost()) %></p>
    <%
        } else {
            String message;
            switch (result) {
                case -1: message = "Customer Not Found"; break;
                case -2: message = "Flight Not Found, or Not Open for Booking (must be Scheduled or Delayed)"; break;
                case -3: message = "Flight Fully Booked"; break;
                case -4: message = "Seat Already Taken"; break;
                case -5: message = "Invalid / Missing Input"; break;
                default: message = "Error (check the server log)"; break;
            }
    %>
            <h1>Recording Reservation Unsuccessful</h1>
            <h2><%= message %></h2>
    <%
        }
    %>

    <p><a href="record_reservation.html">Record Another Reservation</a></p>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Menu</button><br>
    </form>
</body>
</html>