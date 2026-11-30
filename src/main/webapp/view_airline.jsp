<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.model.Airline" %>
<%@ page import="com.dao.AirlineDAO" %>

<%!
    public String esc(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Airlines</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header class = "header">
        <div class = "left-navbar">
            <a href="index.html">
                <h2><i class="fa-solid fa-plane"></i> Flight Booking</h2>
            </a>
        </div>

        <div class="right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Reports</a>
        </div>
    </header>

    <div class="background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <%
        String selectedContinent = request.getParameter("continent");
        if (selectedContinent == null || selectedContinent.trim().isEmpty()) {
            selectedContinent = "All";
        } else {
            selectedContinent = selectedContinent.trim();
        }

        List<Airline> airlines = new ArrayList<>();
        String errorMessage = "";
        String filterLabel = "All".equalsIgnoreCase(selectedContinent)
                ? "All Airlines"
                : selectedContinent + " Airlines";

        try {
            airlines = new AirlineDAO().getAirlinesByContinent(selectedContinent);
        } catch (SQLException e) {
            e.printStackTrace();
            errorMessage = "Could not load airlines.";
        }
    %>

    <div class="view-management">
        <h2 class="page-title"><%= esc(filterLabel) %></h2>

        <form action="view_airline.jsp" method="get" class="filter-bar">
            <label for="continent">Continent</label>
            <select id="continent" name="continent">
                <option value="All" <%= "All".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>All</option>
                <option value="Asia" <%= "Asia".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Asia</option>
                <option value="North America" <%= "North America".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>North America</option>
                <option value="Europe" <%= "Europe".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Europe</option>
                <option value="Oceania" <%= "Oceania".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Oceania</option>
                <option value="South America" <%= "South America".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>South America</option>
                <option value="Africa" <%= "Africa".equalsIgnoreCase(selectedContinent) ? "selected" : "" %>>Africa</option>
            </select>
            <button type="submit" class="form-btn">Filter</button>
        </form>

        <% if (!errorMessage.isEmpty()) { %>
            <p class="empty-message"><%= esc(errorMessage) %></p>
        <% } else if (airlines.isEmpty()) { %>
            <p class="empty-message">No airlines found.</p>
        <% } else { %>
            <div class="table-wrap">
                <table>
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
                            <td><%= esc(a.airline_code) %></td>
                            <td><%= esc(a.airline_name) %></td>
                            <td><%= esc(a.continent) %></td>
                            <td><%= esc(a.contact_no) %></td>
                            <td><%= esc(a.support_email) %></td>
                            <td class="num"><%= a.fleet_size == null ? "N/A" : a.fleet_size %></td>
                            <td><%= esc(a.status) %></td>
                        </tr>
                    <%
                        }
                    %>
                </table>
            </div>
        <% } %>

        <div class="form-actions">
            <a href="airline.html" class="form-btn secondary">Back</a>
        </div>
    </div>
</body>
</html>
