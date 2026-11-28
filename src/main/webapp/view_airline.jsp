<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.model.Airline" %>
<%@ page import="com.dao.AirlineDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Airlines</title>
</head>
<body>
    <h1>Airlines</h1>

    <%
        String selectedContinent = request.getParameter("continent");
        if (selectedContinent == null || selectedContinent.trim().isEmpty()) {
            selectedContinent = "All";
        } else {
            selectedContinent = selectedContinent.trim();
        }

        List<Airline> airlines = new ArrayList<>();
        String errorMessage = null;
        try {
            airlines = new AirlineDAO().getAirlinesByContinent(selectedContinent);
        } catch (SQLException e) {
            errorMessage = "Error loading airlines: " + e.getMessage();
        }
    %>

    <form action="view_airline.jsp" method="get">
        <label for="continent">Continent:</label>
        <select id="continent" name="continent">
            <option value="All" <%= "All".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>All</option>
            <option value="Asia" <%= "Asia".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Asia</option>
            <option value="North America" <%= "North America".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>North America</option>
            <option value="Europe" <%= "Europe".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Europe</option>
            <option value="Oceania" <%= "Oceania".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Oceania</option>
            <option value="South America" <%= "South America".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>South America</option>
            <option value="Africa" <%= "Africa".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Africa</option>
        </select>
        <button type="submit">Filter</button>
    </form>

    <br>

    <% if (errorMessage != null) { %>
        <p><%= errorMessage %></p>
    <% } else { %>
        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>Airline Code</th>
                <th>Airline Name</th>
                <th>Continent</th>
                <th>Contact No.</th>
                <th>Support Email</th>
                <th>Fleet Size</th>
                <th>Status</th>
            </tr>
            <%
                for (Airline a : airlines) {
            %>
                <tr>
                    <td><%= a.getAirlineCode() %></td>
                    <td><%= a.getAirlineName() %></td>
                    <td><%= a.getContinent() %></td>
                    <td><%= a.getContactNo() %></td>
                    <td><%= a.getSupportEmail() %></td>
                    <td><%= a.getFleetSize() == null ? "N/A" : a.getFleetSize() %></td>
                    <td><%= a.getStatus() %></td>
                </tr>
            <%
                }
            %>
        </table>
    <% } %>

    <p><a href="airline.html">Back to Airline Menu</a></p>
</body>
</html>
