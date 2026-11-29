<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.ReservationDAO" %>
<%@ page import="com.model.Reservation" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Update Reservation</title>
</head>
<body>
    <%
        int result = -5;   // stays -5 (invalid input) unless everything below checks out
        Reservation r = new Reservation();

        try {
            String var_booking_number = request.getParameter("booking_number");
            String var_seat_code      = request.getParameter("seat_code");
            String var_travel_class   = request.getParameter("travel_class");
            String var_payment_status = request.getParameter("payment_status");
            String var_booking_status = request.getParameter("booking_status");

            // the payment status may be missing when cancelling, so it is not checked here
            if (var_booking_number != null && var_seat_code != null
                    && var_travel_class != null && var_booking_status != null) {

                r.setbooking_number(Integer.parseInt(var_booking_number.trim()));
                r.setseat_code(var_seat_code);
                r.settravel_class(var_travel_class);
                r.setpayment_status(var_payment_status);
                r.setbooking_status(var_booking_status);

                result = new ReservationDAO().updateReservation(r);   // called ONCE
            }
        } catch (NumberFormatException e) {
            result = -5;
        } catch (Exception e) {
            result = 0;               // database error: the details are in the server log
            e.printStackTrace();
        }

        if (result == 1) {
    %>
            <h1>Update Successful</h1>
            <p>Booking Number: <%= r.getbooking_number() %></p>
            <p>Seat: <%= r.getseat_code() %></p>
            <p>Travel Class: <%= r.gettravel_class() %></p>
            <p>Cost: <%= String.format("%.2f", r.getcost()) %></p>
            <p>Payment Status: <%= r.getpayment_status() %></p>
            <p>Booking Status: <%= r.getbooking_status() %></p>
    <%
        } else {
            String message;
            switch (result) {
                case -1: message = "Booking Not Found"; break;
                case -2: message = "Seat and class can only be changed on a Scheduled or Delayed flight"; break;
                case -4: message = "Seat Already Taken"; break;
                case -5: message = "Invalid / Missing Input"; break;
                case -6: message = "A Paid booking can't go back to Pending"; break;
                case -7: message = "Cancelled bookings can't be edited"; break;
                case -8: message = "Class can't be changed after payment. Cancel and rebook instead."; break;
                default: message = "Error (check the server log)"; break;
            }
    %>
            <h1>Update Unsuccessful</h1>
            <h2><%= message %></h2>
    <%
        }
    %>

    <form action="update_reservation.jsp">
        <button type="submit">Back to Update</button>
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Menu</button>
    </form>
</body>
</html>
