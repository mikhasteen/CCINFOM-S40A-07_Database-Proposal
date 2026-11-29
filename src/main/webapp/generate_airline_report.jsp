<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Airline Report</title>
</head>
<body>
    <jsp:useBean id="F" class="com.model.Flight" scope="page" />
    <%
        F.read_flight();
    %>
    <form action="generate_airline_report_processing.jsp" method="POST">
    Flight Code: <select id="flight_code" name="flight_code" required>
        <option value ="" disabled selected> -- Please Select an Option -- </option>
    <%
        for(int i=0; i<F.flight_codeList.size(); i++) {
    %>
            <option value="<%=F.flight_codeList.get(i)%>">
                <%=F.flight_codeList.get(i)%>
            </option>
    <%
        }
    %>
    </select><br>
        Arrival:        <input type="datetime-local" step="1" id="arrival" name="arrival" required><br>
        Status:         <select id="status" name="status" required>
                            <option value ="" disabled selected> -- Please Select an Option -- </option>
                            <option value="Scheduled">Scheduled</option>
                            <option value="Delayed">Delayed</option>
                            <option value="Cancelled">Cancelled</option>
                            <option value="Completed">Completed</option>
                        </select><br>
        <input type="submit" value="Update Flight">
    </form>

    <form action="flight.html">
        <button type="submit">Back to Flight Management</button><br>
    </form>
</body>
</html>