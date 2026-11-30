<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
    <title>Flight Occupancy Report</title>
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
        <h2 class="page-title">Flight Occupancy Report</h2>
        <form action="flight_occupancy_report_processing.jsp" method="get" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    
                    <label for="month_year">Month and Year:</label>
                    <p>Choose a month. The report lists the flights departing in that month, grouped by route.</p>
        <input type="month" id="month_year" name="month_year"
               pattern="[0-9]{4}-[0-9]{2}" placeholder="YYYY-MM" required>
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
