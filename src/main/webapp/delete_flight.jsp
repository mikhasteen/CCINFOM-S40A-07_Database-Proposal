<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import = "com.model.Flight"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Flight</title>
</head>
<body>
    <%
        List<Flight> flights = new FlightDAO().getAllFlights();
    %>
    <form action="delete_flight_processing.jsp" method="POST">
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
        <input type="submit" value="Delete Flight">
    </form>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>