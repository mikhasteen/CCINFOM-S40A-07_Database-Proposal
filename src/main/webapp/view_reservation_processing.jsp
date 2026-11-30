<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Reservation" %>
<%@ page import="com.dao.ReservationDAO" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Reservations</title>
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
        String var_payment_status = request.getParameter("payment_status");

        List<Reservation> list = null;
        String comment = "";

        try{
            ReservationDAO dao = new ReservationDAO();

            if("Paid".equals(var_payment_status)){
                list = dao.getReservationsByPaymentStatus(var_payment_status);
            }
            else if("Pending".equals(var_payment_status)){
                list = dao.getReservationsByPaymentStatus(var_payment_status);
            }
            else if("Refunded".equals(var_payment_status)){
                list = dao.getReservationsByPaymentStatus(var_payment_status);
            }
            else{
                list = dao.getAllReservations();
            }
        } catch(Exception e){
            e.printStackTrace();
            comment = "Could not load the reservations.";
        }
    %>

    <div class="record-management">
        <h2 class="page-title">Reservations</h2>

        <%
            if(!comment.isEmpty()){
        %>
                <p class="empty-message"><%= comment %></p>
        <%
            }
            else if(list.size() == 0){
        %>
                <p class="empty-message">No reservations found.</p>
        <%
            }
            else{
        %>
                <div class="table-wrap">
                    <table>
                        <tr>
                            <th>Booking Number</th>
                            <th>Customer ID</th>
                            <th>Flight Code</th>
                            <th>Booking Date</th>
                            <th>Seat Code</th>
                            <th>Travel Class</th>
                            <th>Cost</th>
                            <th>Payment Status</th>
                            <th>Booking Status</th>
                        </tr>
        <%
                for(int i = 0; i < list.size(); i++){
                    Reservation r = list.get(i);
        %>
                        <tr>
                            <td><%= r.getbooking_number() %></td>
                            <td><%= r.getcustomer_id() %></td>
                            <td><%= r.getflight_code() %></td>
                            <td><%= r.getbooking_date() %></td>
                            <td><%= r.getseat_code() %></td>
                            <td><%= r.gettravel_class() %></td>
                            <td><%= r.getcost() %></td>
                            <td><%= r.getpayment_status() %></td>
                            <td><%= r.getbooking_status() %></td>
                        </tr>
        <%
                }
        %>
                    </table>
                </div>
        <%
            }
        %>

        <div class="form-actions">
            <a href="reservation.html" class="form-btn secondary">Back</a>
            <a href="view_reservation.jsp" class="form-btn">Change Filter</a>
        </div>
    </div>
</body>
</html>