<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import = "com.model.Flight"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<%!
    public String esc(String s){
        if(s == null){
            return "";
        }
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Flights</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header class = "header">
        <div class = "left-navbar">
            <a href="index.html">
                <h2><i class="fa-solid fa-plane"></i> Flight Booking</h2>
            </a>
        </div>

        <div class = "right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Reports</a>
        </div>
    </header>

    <div class = "background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <%
        String var_status = request.getParameter("status");

        List<Flight> flights = null;
        String comment = "";

        String filter_label = "All Flights";

        try{
            FlightDAO DAO = new FlightDAO();
            if("Scheduled".equals(var_status) || "Delayed".equals(var_status) || "Cancelled".equals(var_status) || "Completed".equals(var_status))
                {
                    flights = DAO.getFlightByStatus(var_status);
                }
                else{
                    flights = DAO.getAllFlights();
                }
        } catch(SQLException e)
        {
            e.printStackTrace();
            comment = "could not load flight: " + e.getMessage();
        }
    %>

    <div class="view-management">
        <h2 class="page-title"><%= esc(filter_label) %></h2>

        <%
            if(!comment.isEmpty()){
        %>
                <p class="empty-message"><%= comment %></p>      
        <%  
            }
            else if(flights.size() == 0){
        %>
                <p class="empty-message">No flight found.</p>
        <%        
            }
            else{
        %>
                <div class="table-wrap">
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
                    for(int i = 0; i < flights.size(); i++)
                    {
                        Flight f = flights.get(i);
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
                </div>
            <%
                }
            %>

        <div class="form-actions">
            <a href="flight.html" class="form-btn secondary">Back</a>
            <a href="view_flight.jsp" class="form-btn">Change Filter</a>
        </div>
    </div>
</body>
</html>