<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import = "java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Delete Customer</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
    <%
        List<Customer> customers = new CustomerDAO().getAllCustomers();
    %>

    <form action="delete_customer_processing.jsp" method="post">
        <label for="customer_id">Customer:</label>
        <select id="customer_id" name="customer_id" required>
            <option value="" disabled selected>-- Select Customer --</option>
            <% for(Customer c: customers){ 
                String middle = "";
                if(c.getmiddle_name() != null && !c.getmiddle_name().isEmpty()){
                    middle = c.getmiddle_name() + " ";
                }
            %>
            <option value="<%= c.getcustomer_id() %>">
                <%= c.getcustomer_id() %> - <%= c.getfirst_name() %> <%= middle %><%= c.getlast_name() %>
            </option>
           <%  } %>
        </select><br>
        <button type = "submit">Delete Customer</button>
    </form>

    <form action="customer.html">
        <button type="submit">Back</button>
    </form>
</body>
</html>