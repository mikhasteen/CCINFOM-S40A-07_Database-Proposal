<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Update Flight</title>
</head>
<body>
    <%
        List<Flight> flights = new FlightDAO().getAllFlights();
    %>
    <form action="update_flight_processing.jsp" method="POST">
    Flight Code: <select id="flight_code" name="flight_code" required>
        <option value ="" disabled selected> -- Please Select an Option -- </option>
    <%
        for(Flight f: flights)
        {
    %>
            <option value="<%= f.getflight_code() %>">
                <%= f.getflight_code() %>
            </option>
    <%
        }
    %>
    </select><br>
        Arrival:        <input type="datetime-local" step="1" id="arrival" name="arrival" required><br>
        Status:         <select id="status" name="status" required>
                            <option value ="" disabled selected> -- Please Select an Option -- </option>
                            <option value="Scheduled">Scheduled</option>
                            <option value="Delayed">Delayed</option>
                            <option value="Cancelled">Cancelled</option>
                            <option value="Completed">Completed</option>
                        </select><br>
        <input type="submit" value="Update Flight">
    </form>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>