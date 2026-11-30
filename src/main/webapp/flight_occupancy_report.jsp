<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Flight Occupancy Report</title>
</head>
<body>
    <h1>Flight Occupancy Report</h1>
    <p>Choose a month. The report lists the flights departing in that month, grouped by route.</p>

    <form action="flight_occupancy_report_processing.jsp" method="GET">
        <label for="month_year">Month and Year:</label>
        <input type="month" id="month_year" name="month_year"
               pattern="[0-9]{4}-[0-9]{2}" placeholder="YYYY-MM" required><br>
        <input type="submit" value="Generate Report">
    </form>

    <form action="reservation.html">
        <button type="submit">Back to Reservation Menu</button>
    </form>
</body>
</html>
