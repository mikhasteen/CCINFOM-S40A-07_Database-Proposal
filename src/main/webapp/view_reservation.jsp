<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Reservations</title>
</head>
<body>
    <form action="view_reservation_processing.jsp" method="GET">
    Payment Status:     <select id="payment_status" name="payment_status" required>
                    <option value="Paid">Paid</option>
                    <option value="Pending">Pending</option>
                    <option value="Refunded">Refunded</option>
                    <option value="All Status">All Status</option>
                </select><br>
        <input type="submit" value="View Reservations">
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Management</button><br>
    </form>
</body>
</html>