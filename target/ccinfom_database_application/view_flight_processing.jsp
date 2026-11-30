<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import = "com.model.Flight"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Flights</title>
</head>
<body>
    <%
        String var_status = request.getParameter("status");
        
        List<Flight> flight = null;
        String comment = "";

        try{
            FlightDAO DAO = new FlightDAO();
            if("Scheduled".equals(var_status) || "Delayed".equals(var_status)
                || "Cancelled".equals(var_status) || "Completed".equals(var_status)){
                    flight = DAO.getFlightByStatus(var_status);
                }
                else{
                    flight = DAO.getAllFlights();
                }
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
            <p>No flights found></p>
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
    }   
    %>
        </table>

    <form action="view_flight.jsp">
        <button type="submit">Back</button><br>
    </form>
</body>
</html>