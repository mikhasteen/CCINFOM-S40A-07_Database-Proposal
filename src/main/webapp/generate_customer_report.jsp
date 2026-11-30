<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.ReportDAO" %>
<%@ page import = "java.util.List" %>
<%@ page import = "java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Customer Value Report</title>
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
        List<Integer> years = null;
        List<String[]> airlines = null;
        String comment = "";

        try{
            years = new ReportDAO().getReportYears();
            airlines = new ReportDAO().getReportAirlines();
        } catch(SQLException e){
            e.printStackTrace();
            comment = "Could not load the filters.";
        }
    %>

    <div class="record-management">
        <h2 class="page-title">Customer Value Report</h2>

        <form action="generate_customer_report_processing.jsp" method="get" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="year">Year</label>
                    <select id="year" name="year" required>
                        <option value="" disabled selected> -- Select a year --</option>
                        <%
                            if(years != null){
                                for(int i = 0; i < years.size(); i++){
                        %>
                                    <option value="<%= years.get(i) %>"><%= years.get(i) %></option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>

                <div class="form-group full">
                    <label for="airline_code">Airline</label>
                    <select id="airline_code" name="airline_code" required>
                        <option value="" disabled selected> -- Select an airline --</option>
                        <%
                            if(airlines != null){
                                for(int i = 0; i < airlines.size(); i++){
                                    String[] airline = airlines.get(i);
                        %>
                                    <option value="<%= airline[0] %>"><%= airline[1] %> (<%= airline[0] %>)</option>
                        <%
                                }
                            }
                        %>
                    </select>
                </div>

                <%
                        if(!comment.isEmpty()){
                    %>
                        <p class="empty-message"><%= comment %></p>
                    <%
                        }
                    %>
            </div>

            <div class="form-actions">
                <a href="reports.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Generate Report</button>
            </div>
        </form>
    </div>
</body>
</html>