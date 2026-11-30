<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.mode.Customer" %>
<%@ page import = "com.util.FormatUtil"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Record Customer</title>
</head>
<body>
    <jsp.useBean id="C" class="com.model.Customer" scope="session"/>
    <%
        String var_first_name = request.getParameter("customer_first_name");
        String var_middle_name = request.getParameter("customer_middle_name");
        String var_last_name = request.getParameter("customer_last_name");
        String var_phone_number = request.getParameter("phone_number");
        String var_country_code = request.getParameter("country_code");
        String var_email = request.getParameter("email");
        String var_passport_number = request.getParameter("passport_number");
        String var_nationality = request.getParameter("nationality");
        String var_birthday = request.getParameter("birthday");
        String var_membership_status = request.getParameter("membership_status");

        int status = -1;
        String comment = "";

        try{
            //required fields 
            if( var_first_name == null || var_first_name.trim().isEmpty() ||
                var_last_name == null || var_last_name.trim().isEmpty() ||
                var_nationality == null || var_nationality.trim().isEmpty() ||
                var_birthday == null || var_birthday.trim().isEmpty()){

                    comment="Please fill out the required fields";
            }
            else{
                //clean phone, email, passport so they store in 1 format
                String phone = FormatUtil.phoneformat(var_country_code, var_phone_number);
                String email = FormatUtil.emailformat(var_email);
                String passport = FormatUtil.passportformat(var_passport_number);

                //make sure the membership is valid
                boolean valid_membership =  var_membership_status !=null 
                                            && (var_membership_status.equals("Regular")
                                            || var_membership_status.equals("Silver")
                                            || var_membership_status.equals("Gold")
                                            || var_membership_status.equals("Platinum"));

                //make sure its the right format
                Date birthday = Date.valueOf(var_birthday.trim());

                if(phone == null){
                    comment = "Invalid phone number";
                }
                else if(email == null){
                    comment = "Invalid email format";
                }
                else if(passport == null){
                    comment = "Invalid passport number";
                }
                else if(!valid_membership){
                    comment = "Invalid membership status";
                }
                else if (!birthday.toLocalDate().isBefore(java.time.LocalDate.now())){
                    comment = "This birthday does not exist";
                }
                else{
                    C.setfirst_name(var_first_name.trim());
                    if(var_middle_name == null || var_middle_name.trim().isEmpty()){
                        C.setmiddle_name(null);
                    }
                    else{
                        C.setmiddle_name(var_middle_name.trim());
                    }

                    C.setlast_name(var_last_name.trim());
                    C.setphone_number(phone);
                    C.setemail(email);
                    C.setpassport_number(passport);
                    C.setnationality(var_nationality);
                    C.setbirthday(birthday);
                    C.setmembership_status(var_membership_status);

                    status = new CustomerDAO().addCustomer(C);
                    if(status <= 0){
                        comment = "could not save";
                    }
                }
            }
        } catch(NullPointerException e){
            comment = "Please fill in all required fields.";
        } catch(IllegalArgumentException e){
            comment = "Invalid birthday.";
        } catch(SQLIntegrityConstraintViolationException e){
            //email, phone number, and passport MUST all be UNIQUE 
            comment = String.valueOf(e.getMessage());
            if(comment.contains("passport_number")){
                comment = "The passport number already exist";
            }
            else if(comment.contains("email")){
                comment = "This email already exist";
            }
            else if(comment.contains("phone_number")){
                comment = "This phone number already exist";
            }
            else{
                comment = "this record already exist";
            }
        }catch(SQLException e){
            e.printStackTrace();
            comment = "Could not save: " + e.getMessage();
        }

        if(status > 0) {
    %>
            <h1>Recording Flight Successful</h1>
            <p>Customer Id: <%=status%></p>
    <%
        } else {
    %>
            <h1>Recording Flight Unsuccessful</h1>
            <p><%= comment %></p>
    <%
        }
    %>
</body>
</html>