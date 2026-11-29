<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, com.model.Reservation, com.dao.ReservationDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Reservations</title>
</head>
<body>
    <%
        String var_payment_status = request.getParameter("payment_status");
        ReservationDAO dao = new ReservationDAO();
        List<Reservation> list;
        if (var_payment_status == null || var_payment_status.equals("All Status")) {
            list = dao.getAllReservations();
        } else {
            list = dao.getReservationsByPaymentStatus(var_payment_status);
        }
    %>
    <table>
        <tr>
            <th>Booking Number</th>
            <th>Customer ID</th>
            <th>Flight Code</th>
            <th>Booking Date</th>
            <th>Seat Code</th>
            <th>Travel Class</th>
            <th>Cost</th>
            <th>Payment Status</th>
            <th>Booking Status</th>
        </tr>
        <% for (Reservation r : list) { %>
            <tr>
                <td><%= r.getbooking_number() %></td>
                <td><%= r.getcustomer_id() %></td>
                <td><%= r.getflight_code() %></td>
                <td><%= r.getbooking_date() %></td>
                <td><%= r.getseat_code() %></td>
                <td><%= r.gettravel_class() %></td>
                <td><%= r.getcost() %></td>
                <td><%= r.getpayment_status() %></td>
                <td><%= r.getbooking_status() %></td>
            </tr>
        <% } %>
    </table>

    <form action="view_reservation.jsp">
        <button type="submit">Back</button><br>
    </form>
</body>
</html>