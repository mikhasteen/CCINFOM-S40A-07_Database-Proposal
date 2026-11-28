<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Flights</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="page" />
    <%
        String var_status = request.getParameter("status");
        F.view_flight(var_status);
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
        for(int i=0; i<F.flight_codeList.size(); i++) {
    %>
            <tr>
                <td><%=F.flight_codeList.get(i)%></td>
                <td><%=F.airline_codeList.get(i)%></td>
                <td><%=F.originList.get(i)%></td>
                <td><%=F.destinationList.get(i)%></td>
                <td><%=F.departureList.get(i)%></td>
                <td><%=F.arrivalList.get(i)%></td>
                <td><%=F.base_fareList.get(i)%></td>
                <td><%=F.statusList.get(i)%></td>
                <td><%=F.capacityList.get(i)%></td>
            </tr>
    <%
        }
    %>
    </table>

    <form action="view_flight.jsp">
        <button type="submit">Back</button><br>
    </form>
</body>
</html>