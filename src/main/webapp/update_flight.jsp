<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Flight</title>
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

    <div class="update-management">
        <h2 class="page-title">Update Flight</h2>
        
        <form action="update_flight_processing.jsp" method="post" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="flight_code">Flight Code</label>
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

                <div class="form-group full">
                    <label for="arrival">Arrival</label>
                    <input type="datetime-local" step="1" id="arrival" name="arrival">
                </div>

                <div class="form-group full">
                    <label for="status">Status</label>
                    <select id="status" name="status">
                            <option value ="" disabled selected> -- Please Select an Option -- </option>
                            <option value="Scheduled">Scheduled</option>
                            <option value="Delayed">Delayed</option>
                            <option value="Cancelled">Cancelled</option>
                            <option value="Completed">Completed</option>
                        </select>
                </div>
            </div>

            <div class="form-actions">
                <a href="flight.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Update Flight</button>
            </div>
        </form>
    </div>

    <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message ={
            success: "Flight updated successfully",
            missing: "Plese fill in all required fields",
            failed: "Could not save the flight"
        };

        if(result){
            const toast = document.getElementById("toast");
            let text = message[result];
            if(!text){
                text = "Something went wrong";
            }

            if(result == "success"){
                const id = params.get("id");
                if(id && /^[0-9]+$/.test(id)){
                    text = text;
                }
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

            history.replaceState(null, " ", "record_flight.html");
        }
    </script>
</body>
</html>