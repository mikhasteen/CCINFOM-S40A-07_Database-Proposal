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
    <title>View Flights</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="page" />
    <%
        String var_flight_code = request.getParameter("flight_code");
        F.flight_code = var_flight_code;

        String var_arrival = request.getParameter("arrival");
        
        if(var_arrival != null && !var_arrival.isBlank())
        {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

            LocalDateTime arrivalDateTime = LocalDateTime.parse(var_arrival);
            F.arrival = arrivalDateTime.format(formatter);
        }

        String var_status = request.getParameter("status");
        F.status = var_status;

        FlightDAO DAO = new FlightDAO();
        int status = DAO.update_flight(F);

        if(status == 1) {
    %>
            <h1>Updating Flight Successful</h1>
    <%
        } else {
    %>
            <h1>Updating Flight Unsuccessful</h1>
    <%
        }
    %>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>