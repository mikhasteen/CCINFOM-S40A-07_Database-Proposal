<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.util.FormatUtil"%>
<%@ page import = "com.model.Customer"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Update Customer</title>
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
        </div>
    </header>
    
    <%
       String var_id = request.getParameter("customer_id");
       String var_country_code = request.getParameter("country_code");
       String var_phone_number = request.getParameter("phone_number");
       String var_email = request.getParameter("email");
       String var_membership_status = request.getParameter("membership_status");

       boolean update = false;
       String comment = "";

       try{
        if(var_id == null || var_id.trim().isEmpty()){
            comment = "Please enter a customer ID";
        }
        else{
            int customer_id = Integer.parseInt(var_id.trim());
            CustomerDAO dao = new CustomerDAO();

            Customer c = dao.getCustomerById(customer_id);

            if(c == null){
                comment = "Cusstomer not found";
            }
            else{
                boolean change = false;

                //phone
                if(var_phone_number != null && !var_phone_number.trim().isEmpty()){
                    String phone = FormatUtil.phoneformat(var_country_code, var_phone_number);
                    if(phone == null){
                        comment = "Invalid phone number";
                    }
                    else{
                        c.setphone_number(phone);
                        change = true;
                    }
                }

                //email
                if(comment.isEmpty() && var_email != null && !var_email.trim().isEmpty()){
                    String email = FormatUtil.emailformat(var_email);
                    if(email == null){
                        comment = "Invalid email format";
                    }
                    else{
                        c.setemail(email);
                        change = true;
                    }
                }

                //membership 
                if(comment.isEmpty() && var_membership_status !=null && !var_membership_status.trim().isEmpty()){
                    if( var_membership_status.equals("Regular")
                        || var_membership_status.equals("Silver")
                        || var_membership_status.equals("Gold")
                        || var_membership_status.equals("Platinum")){
                        c.setmembership_status(var_membership_status);
                        change = true;
                }
                else{
                    comment = "Invalid membership status";
                }
            }

                //save if nothing was invalid
                if(comment.isEmpty()){
                    if(!change){
                        comment = "Nothing to update";
                    }
                    else{
                        update = dao.updateCustomer(c);
                        if(!update){
                            comment = "could not save";
                        }
                    }
                }
            }
        }
    } catch(NumberFormatException e){
        comment = "Invalid customer ID";
    } catch (SQLIntegrityConstraintViolationException e){
        //email and phone number has to be UNIQUE
        comment = String.valueOf(e.getMessage());
        if(comment.contains("email")){
            comment = "This email already exist";
        }
        else if(comment.contains("phone_number")){
            comment = "This phone number already exist";
        }
        else{
            comment = "This record alreaday exist";
        }
    } catch(SQLException e){
        e.printStackTrace();
        comment = "Could not save: " + e.getMessage();
    }
%>
    <div class="record-management">
        <div class="result-card">
            <% if(update){ %>
                <i class="fa-solid fa-circle-check result-icon success"></i>
                <h2>Customer Updated</h2>
                <p>Customer ID: <%= status %></p>
            <% } else{ %>
                <i class="fa-solid fa-circle-xmark result-icon error"></i>
                <h2>Customer Update Unsuccessful</h2>
                <p><%= comment %></p>

                <div class="result-action">
                    <a href="customer.html" class="form-btn secondary">Back</a>
                    <a href="update_customer.jsp" class="form-btn">Try Again</a>
                </div>
            <% 
                } 
            %>
        </div>
    </div>
</body>
</html>