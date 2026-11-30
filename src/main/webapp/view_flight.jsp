<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import = "com.model.Flight"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Flights</title>
</head>
<body>
    <form action="view_flight_processing.jsp" method="GET">
    Status:     <select id="status" name="status" required>
                    <option value ="" disabled selected> -- Please Select an Option -- </option>
                    <option value="Scheduled">Scheduled</option>
                    <option value="Delayed">Delayed</option>
                    <option value="Cancelled">Cancelled</option>
                    <option value="Completed">Completed</option>
                    <option value="All Status">All Status</option>
                </select><br>
        <input type="submit" value="View Flights">
    </form>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>