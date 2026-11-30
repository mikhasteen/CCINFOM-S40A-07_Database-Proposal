<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.AirlineDAO" %>
<%@ page import="com.model.Airline" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Airline</title>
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
        List<Airline> airlines = new ArrayList<>();
        try {
            airlines = new AirlineDAO().getAllAirlines();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    %>

    <div class="update-management">
        <h2 class="page-title">Update Airline</h2>

        <form action="update_airline_processing.jsp" method="post" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="airline_code">Target Airline</label>
                    <select id="airline_code" name="airline_code" required>
                        <option value="" disabled selected>-- Select Airline --</option>
                        <%
                            for (int i = 0; i < airlines.size(); i++) {
                                Airline a = airlines.get(i);
                        %>
                            <option value="<%= a.airline_code %>">
                                <%= a.airline_code %> - <%= a.airline_name %> (<%= a.status %>)
                            </option>
                        <%
                            }
                        %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="airline_name">Airline Name</label>
                    <input type="text" id="airline_name" name="airline_name" maxlength="100" required>
                </div>

                <div class="form-group">
                    <label for="continent">Continent</label>
                    <select id="continent" name="continent" required>
                        <option value="" disabled selected>-- Select Continent --</option>
                        <option value="Asia">Asia</option>
                        <option value="North America">North America</option>
                        <option value="Europe">Europe</option>
                        <option value="Oceania">Oceania</option>
                        <option value="South America">South America</option>
                        <option value="Africa">Africa</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="contact_no">Contact No.</label>
                    <input type="text" id="contact_no" name="contact_no" maxlength="20" required>
                </div>

                <div class="form-group">
                    <label for="support_email">Support Email</label>
                    <input type="email" id="support_email" name="support_email" maxlength="100" required>
                </div>

                <div class="form-group">
                    <label for="fleet_size">Fleet Size (Optional)</label>
                    <input type="number" id="fleet_size" name="fleet_size" min="0" step="1">
                </div>

                <div class="form-group">
                    <label for="status">Status</label>
                    <select id="status" name="status" required>
                        <option value="Active">Active</option>
                        <option value="Inactive">Inactive</option>
                    </select>
                </div>
            </div>

            <div class="form-actions">
                <a href="airline.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Update Airline</button>
            </div>
        </form>
    </div>

    <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message = {
            success: "Airline updated successfully",
            missing: "Please fill in all required fields",
            invalid: "Invalid fleet size or input",
            notfound: "Airline not found",
            failed: "Could not update the airline"
        };

        if (result) {
            const toast = document.getElementById("toast");
            let text = message[result] || "Something went wrong";

            if (result === "success") {
                toast.classList.add("success");
            } else {
                toast.classList.add("error");
            }

            toast.textContent = text;
            toast.classList.add("show");

            setTimeout(function () {
                toast.classList.remove("show");
            }, 4000);

            history.replaceState(null, " ", "update_airline.jsp");
        }
    </script>
</body>
</html>
