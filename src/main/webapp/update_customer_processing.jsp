<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.util.FormatUtil"%>
<%@ page import = "com.model.Customer"%>
<%@ page import="java.sql.*" %>
    
    <%
        request.setCharacterEncoding("UTF-8");

       String var_id = request.getParameter("customer_id");
       String var_country_code = request.getParameter("country_code");
       String var_phone_number = request.getParameter("phone_number");
       String var_email = request.getParameter("email");
       String var_membership_status = request.getParameter("membership_status");

       String result = "";

       try{
        if(var_id == null || var_id.trim().isEmpty()){
            result = "missing";
        }
        else{
            int customer_id = Integer.parseInt(var_id.trim());
            CustomerDAO dao = new CustomerDAO();

            Customer c = dao.getCustomerById(customer_id);

            if(c == null){
                result = "notfound";
            }
            else{
                boolean change = false;

                //phone
                if(var_phone_number != null && !var_phone_number.trim().isEmpty()){
                    String phone = FormatUtil.phoneformat(var_country_code, var_phone_number);
                    if(phone == null){
                        result = "Invalid phone number";
                    }
                    else{
                        c.setphone_number(phone);
                        change = true;
                    }
                }

                //email
                if(result.isEmpty() && var_email != null && !var_email.trim().isEmpty()){
                    String email = FormatUtil.emailformat(var_email);
                    if(email == null){
                        result = "email";
                    }
                    else{
                        c.setemail(email);
                        change = true;
                    }
                }

                //membership 
                if(result.isEmpty() && var_membership_status !=null && !var_membership_status.trim().isEmpty()){
                    boolean valid_membership = false;
                    if( var_membership_status.equals("Regular")
                        || var_membership_status.equals("Silver")
                        || var_membership_status.equals("Gold")
                        || var_membership_status.equals("Platinum")){
                        valid_membership = true;
                    }
                    
                    if(valid_membership){
                        c.setmembership_status(var_membership_status);
                        change = true;
                    }
                    else{
                        result = "membership";
                    }
            }

                //save if nothing was invalid
                if(result.isEmpty()){
                    if(!change){
                        result = "nochange";
                    }
                    else{
                        boolean update = dao.updateCustomer(c);
                        if(update){
                            result = "success";
                        }
                        else{
                            result = "failed";
                        }
                    }
                }
            }
        }
    } catch(NumberFormatException e){
        result = "invalid";
    } catch (SQLIntegrityConstraintViolationException e){
        //email and phone number has to be UNIQUE
        String comment = String.valueOf(e.getMessage());
        if(comment.contains("email")){
            result = "dup_email";
        }
        else if(comment.contains("phone_number")){
            result = "dup_phone";
        }
        else{
            result = "dup";
        }
    } catch(SQLException e){
        e.printStackTrace();
        result = "failed";
    }

    response.sendRedirect("update_customer.jsp?result=" + result);
%>