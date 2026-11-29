<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.ReservationDAO" %>
<%@ page import="com.model.Reservation" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Delete Reservation</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
    <h1>Delete Reservation</h1>
    <%
        List<Reservation> reservations = new ReservationDAO().getAllReservations();
    %>

    <form action="delete_reservation_processing.jsp" method="post"
          onsubmit="return confirm('Delete this reservation permanently?');">
        <label for="booking_number">Reservation:</label>
        <select id="booking_number" name="booking_number" required>
            <option value="" disabled selected>-- Select Reservation --</option>
            <% for (Reservation r : reservations) { %>
            <option value="<%= r.getbooking_number() %>">
                #<%= r.getbooking_number() %> - Customer <%= r.getcustomer_id() %>
                - <%= r.getflight_code() %> - Seat <%= r.getseat_code() %>
                (<%= r.getpayment_status() %>, <%= r.getbooking_status() %>)
            </option>
            <% } %>
        </select><br>
        <button type="submit">Delete Reservation</button>
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Menu</button>
    </form>
</body>
</html>