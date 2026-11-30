<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import = "java.util.List"%>
<%@ page import = "java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Customer</title>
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

        <div class = "right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Reports</a>
        </div>
    </header>

    <div class = "background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <div class="view-management">
        <h2 class="page-title">View Customer</h2>

        <form action="view_customer_processing.jsp" method="post" class="form-card">
             <div class="form-group">
                <label for="membership_status">Membership Status</label>
                <select id="membership_status" name="membership_status">
                    <option value ="" disabled selected> -- Option -- </option>
                    <option value="Regular">Regular</option>
                    <option value="Silver">Silver</option>
                    <option value="Gold">Gold</option>
                    <option value="Platinum">Platinum</option>
                    <option value="View All">View All</option>
                </select>
            </div>

            <div class="form-actions">
                <a href="customer.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">View Filter</button>
            </div>
        </form>
    </div>
</body>
</html>