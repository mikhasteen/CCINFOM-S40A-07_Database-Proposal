<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.AirlineReportDAO" %>
<%@ page import = "java.util.List" %>
<%@ page import = "java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Airline Report</title>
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

    <div class="record-management">
        <h2 class="page-title">Airline Report</h2>

        <form action="generate_airline_report_processing.jsp" method="get" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="month_year">Month</label>
                    For the Month of:   <input type="month" id="month_year" name="month_year" required>
                </div>
            </div>

            <div class="form-actions">
                <a href="reports.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Generate Report</button>
            </div>
        </form>
    </div>
</body>
</html>