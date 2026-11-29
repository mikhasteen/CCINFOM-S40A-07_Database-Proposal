<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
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
        String var_id = request.getParameter("customer_id");

        boolean delete = false;
        String comment= "";
        String name = "";

        try{
            if(var_id == null || var_id.trim().isEmpty()){
                comment = "Please enter a customer ID";
            }
            else{
                int customer_id = Integer.parseInt(var_id.trim());
                CustomerDAO dao = new CustomerDAO(); 

                Customer c = dao.getCustomerById(customer_id);

                if(c == null){
                    comment = "Customer not found";
                }
                else{
                    name = c.getfirst_name() + " " + c.getlast_name();
                    delete = dao.deleteCustomer(customer_id);
                    if(!delete){
                        comment = "could not delete";
                    }
                }
            }
        } catch(NumberFormatException e){
            comment = "Invalid customer ID";
        } catch(SQLIntegrityConstraintViolationException e){
            comment = "Cannot delete this customer";
        } catch(SQLException e){
            e.printStackTrace();
            comment = "Could not delete: " + e.getMessage();
        }

        if(delete) {
    %>
            <h1>Delete Successful</h1>
            <p>Customer Id: <%=delete%></p>
    <%
        } else {
    %>
            <h1>Delete Unsuccessful</h1>
            <p><%= comment %></p>
    <%
        }
    %>
</body>
</html>