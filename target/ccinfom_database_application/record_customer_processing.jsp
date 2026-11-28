<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.customerDAO" %>
<%@ page import="java.util.*" %>
<!-- <%@ page import="java.sql.Date" %> -->
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Record Customer</title>
</head>
<body>
    <jsp:useBean id="C" class="com.model.Customer" scope="session" />
    <%
        String var_first_name = request.getParameter("customer_first_name");
        String var_middle_name = request.getParameter("customer_middle_name");
        String var_last_name = request.getParameter("customer_last_name");
        String var_phone_number = request.getParameter("phone_number");
        String var_email = request.getParameter("email");
        String var_passport_number = request.getParameter("passport_number");
        String var_nationality = request.getParameter("nationality");
        String var_birthday = request.getParameter("birthday");
        String var_membership_status = request.getParameter("membership_status");

        int status = -1;

        try{
            //clear out any possible left over fields 
            C.setfirst_name(var_first_name.trim());

            //allow middle name to be nulled 
            if(var_middle_name == null || var_middle_name.trim().isEmpty()){
                C.setmiddle_name(var_middle_name.trim());
            }
            else{
                C.setmiddle_name(var_middle_name.trim());
            }

            C.setlast_name(var_last_name.trim());
            C.setphone_number(var_phone_number.trim());
            C.setemail(var_email.trim());
            C.setpassport_number(var_passport_number.trim());
            C.setnationality(var_nationality.trim());
            C.setbirthday(Date.valueOf(var_birthday.trim()));
            C.setmembership_status(var_membership_status);

            status = new customerDAO().addCustomer(C);
        } catch(NullPointerException e){
            String comment = "Please fill in all required fields.";
        } catch(IllegalArgumentException e){
            String comment = "Invalid birthday.";
        } catch(SQLException e){
            String comment = "Could not save";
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