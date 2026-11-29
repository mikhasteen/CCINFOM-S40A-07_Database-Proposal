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
</head>
<body>
    <form action="view_customer_processing.jsp" method="GET">
        Membership Status: <select id="membership_status" name="membership_status" required>
                                <option value="" disabled selected> -- Choose an Option --</option>
                                <option value="Regular">Regular</option>
                                <option value="Silver">Silver</option>
                                <option value="Gold">Gold</option>
                                <option value="Platinum">Platinum</option>
                                <option value="All Status">All Status</option>
                            </select><br>
                            <input type="submit" value="View Customers">
    </form>

    <form action="customer.html">
        <button type="submit">Back</button><br>
    </form>
</body>