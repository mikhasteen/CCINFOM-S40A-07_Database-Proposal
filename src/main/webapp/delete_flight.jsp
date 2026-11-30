<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import = "com.model.Flight"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Delete Flight</title>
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

    <%
        List<Flight> flights = new FlightDAO().getAllFlights();
    %>

    <div class="delete-management">
        <h2 class="page-title">Delete Flight</h2>
        
        <form action="delete_flight_processing.jsp" method="post" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="flight_code">Flight</label>
                    <select id="flight_code" name="flight_code" required>
                            <option value="" disabled selected> -- Select Flight --</option>
                            <% 
                                for(int i = 0; i < flights.size(); i++){
                                    Flight f = flights.get(i);
                            %>
                                <option value="<%= f.getflight_code() %>">
                                    <%= f.getflight_code() %>
                                </option>
                            <%  
                                } 
                            %>
                    </select>
                </div>
            </div>

            <div class="form-actions">
                <a href="flight.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Delete Flight</button>
            </div>
        </form>
    </div>

    <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message ={
            success: "Flight delete sucessful",
            missing: "Plese fill in all required fields",
            invalid: "Invalid flight",
            notfound: "Flight not found",
            inuse: "Cannot delete this flight because they still have existing records",
            failed: "Could not save the flight"
        };

        if(result){
            const toast = document.getElementById("toast");
            let text = message[result];
            if(!text){
                text = "Something went wrong";
            }

            if(result == "success"){
                toast.classList.add("success");
            }
            else{
                toast.classList.add("error");
            }

            toast.textContent = text;
            toast.classList.add("show");

            setTimeout(function(){
                toast.classList.remove("show");
            }, 4000);

            history.replaceState(null, " ", "delete_flight.html");
        }
    </script>
</body>
</html>