<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer" %>
<%@ page import = "com.util.FormatUtil"%>
<%@ page import="java.sql.*" %>

    <%
        request.setCharacterEncoding("UTF-8");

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
        String result = "";

        try{
            //required fields 
            if( var_first_name == null || var_first_name.trim().isEmpty() ||
                var_last_name == null || var_last_name.trim().isEmpty() ||
                var_nationality == null || var_nationality.trim().isEmpty() ||
                var_birthday == null || var_birthday.trim().isEmpty()){

                    result="missing";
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
                    result = "phone";
                }
                else if(email == null){
                    result = "email";
                }
                else if(passport == null){
                    result = "passport";
                }
                else if(!valid_membership){
                    result = "memership";
                }
                else if (!birthday.toLocalDate().isBefore(java.time.LocalDate.now())){
                    result = "birthday";
                }
                else{
                    Customer C = new Customer();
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
                        result = "failed";
                    }
                }
            }
        } catch(NullPointerException e){
            result = "missing";
        } catch(IllegalArgumentException e){
            result = "birthday";
        } catch(SQLIntegrityConstraintViolationException e){
            //email, phone number, and passport MUST all be UNIQUE 

            String message = String.valueOf(e.getMessage());
            if(message.contains("passport_number")){
                result = "dup_passport";
            }
            else if(message.contains("email")){
                result = "dup_email";
            }
            else if(message.contains("phone_number")){
                result = "dup_email";
            }
            else{
                result = "dup";
            }
        }catch(SQLException e){
            e.printStackTrace();
            result = "failed";
        }

        if(status > 0) {
            response.sendRedirect("record_customer.html?result=success&id=" + status);
        } else {
            response.sendRedirect("record_customer.html?result=" + result);
        }
    %>
