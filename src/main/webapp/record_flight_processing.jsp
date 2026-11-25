<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Record Flight</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="session" />
    <%
        String var_flight_code = request.getParameter("flight_code");
        F.flight_code = var_flight_code;

        F.airline_code = var_flight_code.substring(0, 2);

        String var_origin = request.getParameter("origin");
        F.origin = var_origin;

        String var_destination = request.getParameter("destination");
        F.destination = var_destination;

        String var_departure = request.getParameter("departure");
        F.departure = var_departure;

        String var_arrival = request.getParameter("arrival");
        F.arrival = var_arrival;

        double var_base_fare = Double.parseDouble(request.getParameter("base_fare"));
        F.base_fare = var_base_fare;

        int status = F.record_flight();

        if(status == 1) {
    %>
            <h1>Flight Management Successful</h1>
    <%
        } else {
    %>
            <h1>Flight Management Unsuccessful</h1>
    <%
        }
    %>
</body>
</html>