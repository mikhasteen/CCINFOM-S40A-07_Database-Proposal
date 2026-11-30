<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Delete Flight</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="session" />
    <%
        String var_flight_code = request.getParameter("flight_code");
        F.flight_code = var_flight_code;

        FlightDAO DAO = new FlightDAO();
        int status = DAO.delete_flight(F);

        if(status == 1) {
    %>
            <h1>Deleting Flight Successful</h1>
    <%
        } else {
    %>
            <h1>Deleting Flight Unsuccessful</h1>
    <%
        }
    %>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>