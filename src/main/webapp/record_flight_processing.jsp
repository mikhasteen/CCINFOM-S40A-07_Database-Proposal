<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Record Flight</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="session" />
    <%
        String var_flight_code = request.getParameter("flight_code").trim();
        F.flight_code = var_flight_code;

        F.airline_code = var_flight_code.substring(0, 2);

        String var_origin = request.getParameter("origin").trim();
        F.origin = var_origin;

        String var_destination = request.getParameter("destination").trim();
        F.destination = var_destination;

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        String var_departure = request.getParameter("departure");
        LocalDateTime departureDateTime = LocalDateTime.parse(var_departure);
        F.departure = departureDateTime.format(formatter);

        String var_arrival = request.getParameter("arrival");
        LocalDateTime arrivalDateTime = LocalDateTime.parse(var_arrival);
        F.arrival = arrivalDateTime.format(formatter);

        double var_base_fare = Double.parseDouble(request.getParameter("base_fare"));
        F.base_fare = var_base_fare;

        int var_capacity = Integer.parseInt(request.getParameter("capacity"));
        F.capacity = var_capacity;

        if(arrivalDateTime.isBefore(departureDateTime))
        {
    %>
            <h1>Recording Flight Unsuccessful</h1>
            <h2>Invalid Arrival</h2>
    <%
        } else
        {
            FlightDAO DAO = new FlightDAO();
            int status = DAO.record_flight(F);

            if(status == 1)
            {
    %>
                <h1>Recording Flight Successful</h1>
    <%
            } else
            {
    %>
                <h1>Recording Flight Unsuccessful</h1>
    <%
            }
        }
    %>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>