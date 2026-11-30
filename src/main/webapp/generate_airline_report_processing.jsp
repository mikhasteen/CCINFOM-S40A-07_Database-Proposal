<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.BookedFlightRow" %>
<%@ page import = "com.dao.AirlineReportDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>
<%@ page import="java.sql.*" %>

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

        <div class = "right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Report</a>
        </div>
    </header>

    <div class = "background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <%
        String var_month_year = request.getParameter("month_year");
        List<BookedFlightRow> rows = null;

        String comment = "";
        String report_title = "Airline Report";

        try{
            if(var_month_year == null || var_month_year.isBlank()){
                comment = "Please select a month";
            }
            else{
                report_title = "Airline Report: " + var_month_year;
                rows = new AirlineReportDAO().getAirlineReport(var_month_year);
            }
        } catch (NullPointerException e){
            comment = "Please select a month.";
        } catch(NumberFormatException e){
            comment = "Please select a month.";
        } catch(SQLException e){
            e.printStackTrace();
            comment = "Could not generate the report.";
        }
    %>

    <div class="reports-management">
        <h2 class="page-title"><%= report_title %></h2>

        <%
            if(!comment.isEmpty()){
        %>
                <p class="empty-message"><%= comment %></p>
        <%
            }
            else if(rows.size() == 0){
        %>
                <p class="empty-message">No booking found for that year.</p>
        <%        
            }
            else{
        %>
                <div class="table-wrap">
                    <table>
                        <tr>
                            <th>Airline Code</th>
                            <th>Airline Name</th>
                            <th>Total Booked Flights</th>
                        </tr> 
        <%
                for(int i = 0; i < rows.size(); i++){
                    BookedFlightRow r = rows.get(i);
            %>
                        <tr>
                            <td><%= r.getairline_code() %></td>
                            <td><%= r.getairline_name() %></td>
                            <td><%= r.gettotal_booked_flights() %></td>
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
            <a href="reports.html" class="form-btn secondary">Back</a>
            <a href="generate_airline_report.jsp" class="form-btn">Change Month</a>
        </div>
    </div>
</body>
</html>