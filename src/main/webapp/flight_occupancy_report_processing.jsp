<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.dao.FlightOccupancyDAO" %>
<%@ page import="com.model.FlightOccupancy" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Flight Occupancy Report</title>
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
            <a href="reports.html">Report</a>
        </div>
    </header>

    <div class = "background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <%
        String var_month_year = request.getParameter("month_year");   // sent as YYYY-MM
        String error = null;
        String report_title = "Flight Occupancy Report";
        int year = 0;
        int month = 0;
        List<FlightOccupancy> flights = null;
        List<FlightOccupancy> routes = null;

        if (var_month_year == null || !var_month_year.trim().matches("\\d{4}-\\d{2}")) {
            error = "Please choose a valid month and year.";
        } else {
            try {
                year = Integer.parseInt(var_month_year.trim().substring(0, 4));
                month = Integer.parseInt(var_month_year.trim().substring(5, 7));

                FlightOccupancyDAO dao = new FlightOccupancyDAO();
                flights = dao.getFlightOccupancy(year, month);
                routes = dao.getRouteOccupancy(flights);
            } catch (IllegalArgumentException e) {
                error = "Invalid month or year.";
            } catch (Exception e) {
                e.printStackTrace();
                error = "Could not generate the report (check the server log).";
            }
        }
    %>

    <div class="reports-management">
        <h2 class="page-title"><%= report_title %></h2>

                <%
            if(error != null){
        %>
                <p class="empty-message"><%= error %></p>
        <%
            } else if(flights.isEmpty()){
        %>
                <p class="empty-message">No flights departing in this month.</p>
        <%
            } else {
        %>
                <div class="table-wrap">
                    <table>
                    <tr>
                        <th>Route</th>
                        <th>Flight Code</th>
                        <th>Departure</th>
                        <th>Total Seat Capacity</th>
                        <th>Seats Booked</th>
                        <th>Occupancy</th>
                    </tr>
    <%
                for (FlightOccupancy rt : routes) {
    %>
                    <tr>
                       <td><%= rt.getorigin() %> &rarr; <%= rt.getdestination() %></td>
                        <td>Route total (<%= rt.getflight_count() %> flight<%= rt.getflight_count() == 1 ? "" : "s" %>)</td>
                        <td></td>
                        <td><%= rt.getcapacity() %></td>
                        <td><%= rt.getbooked_seats() %></td>
                        <td><%= String.format("%.2f", rt.getoccupancy()) %>%</td>
                    </tr>
    <%
                    for (FlightOccupancy f : flights) {
                        if (f.getorigin().equals(rt.getorigin())
                                && f.getdestination().equals(rt.getdestination())) {
    %>
                    <tr>
                        <td></td>
                        <td><%= f.getflight_code() %></td>
                        <td><%= f.getdeparture() %></td>
                        <td><%= f.getcapacity() %></td>
                        <td><%= f.getbooked_seats() %></td>
                        <td><%= String.format("%.2f", f.getoccupancy()) %>%</td>
                    </tr>
    <%
                        }
                    }
                }
    %>
                    </table>
                </div>
        <%
            }
        %>
        <div class="form-actions">
            <a href="reports.html" class="form-btn secondary">Back</a>
            <a href="flight_occupancy_report.jsp" class="form-btn">Change Month</a>
        </div>
    </div>
</body>
</html>
