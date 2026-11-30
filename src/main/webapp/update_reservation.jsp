<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.ReservationDAO" %>
<%@ page import = "com.model.Reservation"%>
<%@ page import = "java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Reservation</title>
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
        List<Reservation> reservations = new ReservationDAO().getAllReservations();
    %>

    <div class="update-management">
        <h2 class="page-title">Update Reservation</h2>
        
        <form action="update_reservation_processing.jsp" method="post" class="form-card">
            <div class="form-group full">
                <label for="booking_number">Booking Number</label>
                <select id="booking_number" name="booking_number" required>
                            <option value="" disabled selected>-- Select Reservation --</option>
                            <% for (Reservation r : reservations) { %>
                            <option value="<%= r.getbooking_number() %>">
                                #<%= r.getbooking_number() %> - Customer <%= r.getcustomer_id() %>
                                - <%= r.getflight_code() %> - Seat <%= r.getseat_code() %>
                                (<%= r.getpayment_status() %>, <%= r.getbooking_status() %>)
                            </option>
                            <% } %>
                        </select>
            </div>

            <div class="form-group">
                <label for="seat_code">Seat Code (ignore when cancelling)</label>
                <input type="text" id="seat_code" name="seat_code" maxlength="3" required>
            </div>

            <div class="form-group full">
                <label for="travel_class">Travel Class (ignored when cancelling; can't change once paid)</label>
                <select id="travel_class" name="travel_class" required>
                    <option value="" disabled selected>-- Travel Class --</option>
                    <option value="Economy">Economy</option>
                    <option value="Business">Business</option>
                    <option value="First">First Class</option>
                </select>
            </div>

            <div class="form-group">
                <label for="payment_stauts">Payment Status</label>
                <select id="payment_status" name="payment_status" required>
                    <option value="" disabled selected>-- Payment Status --</option>
                    <option value="Pending">Pending</option>
                    <option value="Paid">Paid</option>
                </select>
            </div>

            <div class="form-group">
                <label for="booking_stauts">Booking Status</label>
                <select id="booking_status" name="booking_status" required>
                    <option value="" disabled selected>-- Booking Status --</option>
                    <option value="Confirmed">Confirmed</option>
                    <option value="Cancelled">Cancelled</option>
                </select>
            </div>

            <div class="form-actions">
                <a href="reservation.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Update Reservation</button>
            </div>
        </form>
    </div>

    <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message ={
            success: "Reservation recorded successfully",
            not_found: "Reservation not found",
            flight_locked: "Flight not found",
            seat_taken: "That seat is already taken",
            missing: "Plese fill in all required fields",
            no_pending: "There are no pending payments",
            cancelled: "Reservation has been cancelled",
            class_locked: "Class is locked",
            failed: "Could not save the customer"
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

            history.replaceState(null, " ", "record_customer.html");
        }
    </script>
</body>
</html>