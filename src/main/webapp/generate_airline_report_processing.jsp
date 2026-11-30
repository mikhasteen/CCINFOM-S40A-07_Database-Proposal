<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Flights</title>
</head>
<body>
    <%
        String var_departure = request.getParameter("month_year");
        YearMonth departureMonth = YearMonth.parse(var_departure);
        var_departure = departureMonth.toString();

        List<Flight> flight = null;
        String comment = "";

        try
        {
            FlightDAO DAO = new FlightDAO();
            flight = DAO.getSuccessfulFlightByMonth(var_departure);

        } catch(SQLException e)
        {
            e.printStackTrace();
            comment = "could not load flight: " + e.getMessage();
        }

        if(!comment.isEmpty())
        {
    %>
            <p><%= comment %></p>
    <%
        } else if (flight.isEmpty())
        {
    %>
            <p>No flights found</p>
    <%
        } else
        {
    %>
        <table>
        <tr>
            <th>Flight Code</th>
            <th>Airline Code</th>
            <th>Origin</th>
            <th>Destination</th>
            <th>Departure</th>
            <th>Arrival</th>
            <th>Base Fare</th>
            <th>Status</th>
            <th>Capacity</th>
        </tr>
    <%
            for(int i = 0; i < flight.size(); i++){
                Flight f = flight.get(i);
    %>
                <tr>
                    <td><%= f.getflight_code() %></td>
                    <td><%= f.getairline_code() %></td>
                    <td><%= f.getorigin() %></td>
                    <td><%= f.getdestination() %></td>
                    <td><%= f.getdeparture() %></td>
                    <td><%= f.getarrival() %></td>
                    <td><%= f.getbase_fare() %></td>
                    <td><%= f.getstatus() %></td>
                    <td><%= f.getcapacity() %></td>
                </tr>
    <%
            }
    %>
        </table>

            <h3>Total Successful Flights: <%= flight.size() %></h3>
    <%
        }
    %>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>