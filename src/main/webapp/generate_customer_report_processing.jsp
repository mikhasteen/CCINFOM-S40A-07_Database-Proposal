<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.ReportDAO" %>
<%@ page import = "com.model.ValueCustomerRow" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Customer Value Report</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header class = "header">
        <div class = "left-navbar">
            <h2><i class="fa-solid fa-plane"></i> Flight Booking</h2>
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
        String var_year = request.getParameter("year");
        List<ValueCustomerRow> rows = null;
        String comment = "";
        String report_title = "Value Customer Report";

        try{
            if(var_year == null || var_year.trim().isEmpty()){
                comment = "Please select a year";
            }
            else{
                int year = Integer.parseInt(var_year.trim());

                if(year < 2000 || year > 2100){
                    comment = "Please select a valid year";
                }
                else{
                    report_title = "Value Customer Report: " + year;
                    rows = new ReportDAO().getValueCustomerReport(year);
                }
            }
        } catch (NullPointerException e){
            comment = "Please select a year.";
        } catch(NumberFormatException e){
            comment = "Please select a year.";
        } catch(SQLException e){
            e.printStackTrace();
            comment = "Could not generate the report.";
        }
    %>

    <div class="customer-management">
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
                            <th>Airline</th>
                            <th>Rank</th>
                            <th>Customer</th>
                            <th>Total Booking</th>
                        </tr> 
        <%
                String current_airline = "";
                int rank = 0;
                int position = 0;
                int previous_total = 0;

                for(int i = 0; i < rows.size(); i++){
                    ValueCustomerRow r = rows.get(i);

                    String airline = r.getairline_name();
                    if(airline == null){
                        airline = "";
                    }

                    if(!airline.equals(current_airline)){
                        current_airline = airline;
                        position=1;
                        rank = 1;
                    }
                    else{
                        position++;
                        if(r.gettotal_bookings() != previous_total){
                            rank = position;
                        }
                    }
                    previous_total = r.gettotal_bookings();
            %>
                        <tr>
                            <td><%= r.getairline_name() %></td>
                            <td><%= r.getrank() %></td>
                            <td><%= r.getcustomer_name() %></td>
                            <td><%= r.gettotal_bookings() %></td>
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
            <a href="report_value_customer.jsp" class="form-btn">Change Year</a>
        </div>
    </div>
</body>
</html>