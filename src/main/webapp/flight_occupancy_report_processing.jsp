<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.dao.FlightOccupancyDAO" %>
<%@ page import="com.model.FlightOccupancy" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Flight Occupancy Report</title>
</head>
<body>
    <%
        String var_month_year = request.getParameter("month_year");   // sent as YYYY-MM
        String error = null;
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

        if (error != null) {
    %>
            <h1>Flight Occupancy Report</h1>
            <h2><%= error %></h2>
    <%
        } else {
            String monthName = java.time.Month.of(month)
                    .getDisplayName(java.time.format.TextStyle.FULL, java.util.Locale.ENGLISH);
    %>
            <h1>Flight Occupancy Report: <%= monthName %> <%= year %></h1>
    <%
            if (flights.isEmpty()) {
    %>
                <p>No flights departing in this month.</p>
    <%
            } else {
    %>
                <table border="1" cellpadding="4">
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
                    <tr style="background:#eeeeee; font-weight:bold;">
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
    <%
            }
        }
    %>

    <form action="flight_occupancy_report.jsp">
        <button type="submit">Back</button>
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Menu</button>
    </form>
</body>
</html>
