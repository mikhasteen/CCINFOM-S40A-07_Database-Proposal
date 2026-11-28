<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.customerDAO" %>
<%@ page import = "com.util.*"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Update Customer</title>
</head>
<body>
    <jsp:useBean id="C" class="com.model.Customer" scope="session" />
    <%
        String var_customer_id = request.getParameter("customer_id");
        String var_phone_number = request.getParameter("phone_number");
        String var_email = request.getParameter("email");
        String var_passport_number = request.getParameter("passport_number");
        String var_membership_status = request.getParameter("membership_status");

        int status = -1;

        try{
            String comment = "";
            int customer_id = Integer.parseInt(var_customer_id.trim());

            //clean phone, email, passport so they store in 1 format
            String phone = FormatUtil.phoneformat(var_phone_number);
            String email = FormatUtil.emailformat(var_email);
            String passport = FormatUtil.passportformat(var_passport_number);

            if(phone == null){
                comment = "Phone number start with '+'";
            }
            else if(email == null){
                comment = "Please input a valid email address"
            }
            else if(passport == null){
                comment = "Passport number must be 6-9 letters or digits long";
            }
            else if (!var_membership_status.equals("Regular") &&
                    !var_membership_status.equals("Silver") &&
                    !var_membership_status.equals("Gold") && 
                    !var_membership_status.equals("Platinum"));
            }else{
                //clear out any possible left over fields 
                C.setfirst_name(var_first_name.trim());

                //allow middle name to be nulled 
                if(var_middle_name == null || var_middle_name.trim().isEmpty()){
                    C.setmiddle_name(var_middle_name.trim());
                }
                else{
                    C.setmiddle_name(var_middle_name.trim());
                }

                C.setcustomer_id(customer_id);
                C.setphone_number(var_phone_number.trim());
                C.setemail(var_email.trim());
                C.setpassport_number(var_passport_number.trim());
                C.setmembership_status(var_membership_status);

                boolean update = new CustomerDAO().updateCustomer(C);
                if(update){
                    status = 1;
                }
                else{
                    String comment = "No customer found with ID " +customer_id + ".";
                }
        }catch(NullPointerException e){
            String comment = "Please fill in all required fields.";

        } catch(SQLIntegrityConstraintViolationException e){
            String display ="";

            //email, phone number, and passport MUST all be UNIQUE 
            String msg = String.valueOf(e.getMessage());
            if(msg.contains("passsport_number")){
                display = "The passport number already exist";
            }
            else if(msg.contains("email")){
                display = "This email already exist";
            }
            else if(msg.contains("phone_number")){
                display = "This phone number already exist";
            }
            else{
                display = "this record already exist";
            }
        }catch(SQLException e){
            e.printStackTrace();
            String comment = "Could not save: " + e.getMessage();
        }
        if(status > 0) {
    %>
            <h1>Recording Flight Successful</h1>
    <%
        } else {
    %>
            <h1>Recording Flight Unsuccessful</h1>
    <%
        }
    %>
</body>
</html>