<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import = "java.util.List"%>
<%@ page import="java.sql.*" %>

<%!
    public String esc(String s){
        if(s == null){
            return "";
        }
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>View Customers</title>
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
        String var_status = request.getParameter("membership_status");
        List<Customer> customers = null;
            String comment = "";
            String filter_label = "All Customers";

            try{
                CustomerDAO dao = new CustomerDAO();

                if("Regular".equals(var_status)
                    || ("Silver").equals(var_status)
                    || ("Gold").equals(var_status)
                    || ("Platinum").equals(var_status)){
                        customers = dao.getCustomerByMembershipStatus(var_status);
                        filter_label = var_status + " Customers";
                    }
                else{
                    customers = dao.getAllCustomers();
                }
            } catch(SQLException e){
                e.printStackTrace();
                comment = "Could not load the customers";
            }
    %>

    <div class="view-management">
        <h2 class="page-title"><%= esc(filter_label) %></h2>

        <%
            if(!comment.isEmpty()){
        %>
                <p class="empty-message"><%= comment %></p>      
        <%  
            }
            else if(customers.size() == 0){
        %>
                <p class="empty-message">No customer found.</p>
        <%        
            }
            else{
        %>
                <div class="table-wrap">
                    <table>
                        <tr>
                            <th>Id</th>
                            <th>Name</th>
                            <th>Phone Number</th>
                            <th>Email</th>
                            <th>Passport Number</th>
                            <th>Nationality</th>
                            <th>Birthday</th>
                            <th>Age</th>
                            <th>Membership Status</th>
                        </tr> 
            <%
                    for(int i = 0; i < customers.size(); i++){
                        Customer c = customers.get(i);

                        String middle = "";
                        if(c.getmiddle_name() != null && !c.getmiddle_name().isEmpty()){
                            middle = c.getmiddle_name() + " ";
                        }

                        String birthday ="";
                        int age = 0;
                        if(c.getbirthday() !=null){
                            birthday = c.getbirthday().toString();
                            age = java.time.Period.between(c.getbirthday().toLocalDate(), java.time.LocalDate.now()).getYears();
                        }
                %>
                            <tr>
                                <td><%= c.getcustomer_id() %></td>
                                <td><%= esc(c.getfirst_name()) %> <%= middle %><%= c.getlast_name() %></td>
                                <td><%= esc(c.getphone_number()) %></td>
                                <td><%= esc(c.getemail()) %></td>
                                <td><%= esc(c.getpassport_number()) %></td>
                                <td><%= esc(c.getnationality()) %></td>
                                <td><%= birthday %></td>
                                <td><%= age %></td>
                                <td><%= esc(c.getmembership_status()) %></td>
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
            <a href="customer.html" class="form-btn secondary">Back</a>
            <a href="view_customer.jsp" class="form-btn">Change Filter</a>
        </div>
    </div>
</body>
</html>