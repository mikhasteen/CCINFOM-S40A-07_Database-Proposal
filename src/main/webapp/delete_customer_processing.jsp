<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import="java.sql.*" %>

    <%
        request.setCharacterEncoding("UTF-8");

        String var_id = request.getParameter("customer_id");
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
                    boolean delete = dao.deleteCustomer(customer_id);
                    if(delete){
                        result = "success";
                    }
                    else{
                        result="failed";
                    }
                }
            }
        } catch(NumberFormatException e){
            result = "invalid";
        } catch(SQLIntegrityConstraintViolationException e){
            result = "inuse";
        } catch(SQLException e){
            e.printStackTrace();
            result = "failed";
        }

        response.sendRedirect("delete_customer.jsp?result=" + result);
    %>