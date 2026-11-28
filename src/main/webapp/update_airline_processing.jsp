<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.model.Airline" %>
<%@ page import="com.dao.AirlineDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Update Airline</title>
</head>
<body>
    <%
        String var_airline_code = request.getParameter("airline_code");
        String var_airline_name = request.getParameter("airline_name");
        String var_continent = request.getParameter("continent");
        String var_contact_no = request.getParameter("contact_no");
        String var_support_email = request.getParameter("support_email");
        String var_fleet_size = request.getParameter("fleet_size");
        String var_status = request.getParameter("status");

        int status = -1;
        String errorDetail = null;

        try {
            if (var_airline_code == null || var_airline_code.trim().isEmpty()
                    || var_airline_name == null || var_airline_name.trim().isEmpty()
                    || var_continent == null || var_continent.trim().isEmpty()
                    || var_contact_no == null || var_contact_no.trim().isEmpty()
                    || var_support_email == null || var_support_email.trim().isEmpty()
                    || var_status == null || var_status.trim().isEmpty()) {
                throw new IllegalArgumentException("Please fill in all required fields.");
            }

            Integer fleetSizeObj = null;
            if (var_fleet_size != null && !var_fleet_size.trim().isEmpty()) {
                int parsedFleet = Integer.parseInt(var_fleet_size.trim());
                if (parsedFleet < 0) {
                    throw new IllegalArgumentException("Fleet size cannot be negative.");
                }
                fleetSizeObj = parsedFleet;
            }

            Airline airline = new Airline(
                var_airline_code.trim(),
                var_airline_name.trim(),
                var_continent.trim(),
                var_contact_no.trim(),
                var_support_email.trim(),
                fleetSizeObj,
                var_status.trim()
            );

            status = new AirlineDAO().updateAirline(airline);
        } catch (IllegalArgumentException | SQLException e) {
            errorDetail = e.getMessage();
            status = -1;
        }

        if (status > 0) {
    %>
            <h1>Updating Airline Successful</h1>
    <%
        } else {
    %>
            <h1>Updating Airline Unsuccessful</h1>
            <% if (errorDetail != null) { %>
                <p><%= errorDetail %></p>
            <% } %>
    <%
        }
    %>
    <p>
        <a href="update_airline.html">Update Another Airline</a> |
        <a href="view_airline.jsp">View Airlines</a> |
        <a href="airline.html">Back to Airline Menu</a>
    </p>
</body>
</html>
