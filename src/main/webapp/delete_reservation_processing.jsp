<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.ReservationDAO" %>
<%@ page import="com.dao.CustomerDAO" %>
<%@ page import="com.model.Reservation" %>
<%@ page import="com.model.Customer" %>
<%@ page import="java.sql.SQLException" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Reservation</title>
</head>
<body>
    <%
        boolean delete = false;
        String comment = "";
        int booking_number = 0;
        String flight_code = "";
        String seat_code = "";
        String name = "";

        try {
            String var_booking_number = request.getParameter("booking_number");

            if (var_booking_number == null || var_booking_number.trim().isEmpty()) {
                comment = "Please select a reservation";
            } else {
                booking_number = Integer.parseInt(var_booking_number.trim());
                ReservationDAO dao = new ReservationDAO();

                Reservation r = dao.getReservationByBookingNumber(booking_number);

                if (r == null) {
                    comment = "Reservation not found";
                } else {
                    flight_code = r.getflight_code();
                    seat_code = r.getseat_code();

                    Customer c = new CustomerDAO().getCustomerById(r.getcustomer_id());
                    if (c != null) {
                        name = c.getfirst_name() + " " + c.getlast_name();
                    }

                    delete = dao.deleteReservation(booking_number);
                    if (!delete) {
                        comment = "Could not delete";
                    }
                }
            }
        } catch (NumberFormatException e) {
            comment = "Invalid booking number";
        } catch (SQLException e) {
            e.printStackTrace();
            comment = "Database error (check the server log)";
        }

        if (delete) {
    %>
            <h1>Delete Successful</h1>
            <p>Booking Number: <%= booking_number %></p>
            <p>Customer: <%= name %></p>
            <p>Flight: <%= flight_code %>, Seat <%= seat_code %></p>
    <%
        } else {
    %>
            <h1>Delete Unsuccessful</h1>
            <p><%= comment %></p>
    <%
        }
    %>

    <form action="delete_reservation.jsp">
        <button type="submit">Back</button>
    </form>
</body>
</html>