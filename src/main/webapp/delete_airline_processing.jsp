<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.dao.AirlineDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Airline</title>
</head>
<body>
    <%
        String var_airline_code = request.getParameter("airline_code");
        int status = -1;
        String errorDetail = null;

        try {
            if (var_airline_code == null || var_airline_code.trim().isEmpty()) {
                throw new IllegalArgumentException("Airline code is required.");
            }

            status = new AirlineDAO().deleteAirline(var_airline_code.trim());
        } catch (IllegalArgumentException | SQLException e) {
            errorDetail = e.getMessage();
            status = -1;
        }

        if (status > 0) {
    %>
            <h1>Deleting Airline Successful</h1>
    <%
        } else {
    %>
            <h1>Deleting Airline Unsuccessful</h1>
            <% if (errorDetail != null) { %>
                <p><%= errorDetail %></p>
            <% } %>
    <%
        }
    %>
    <p>
        <a href="delete_airline.html">Delete Another Airline</a> |
        <a href="view_airline.jsp">View Airlines</a> |
        <a href="airline.html">Back to Airline Menu</a>
    </p>
</body>
</html>
