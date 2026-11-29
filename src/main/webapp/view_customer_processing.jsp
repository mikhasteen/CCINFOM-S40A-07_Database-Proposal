<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import = "java.util.List"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>View Customer</title>
</head>
<body>
    <%
        String var_status = request.getParameter("membership_status");

        List<Customer> customer = null;
        String comment = "";

        try{
            CustomerDAO dao = new CustomerDAO();
            if("Regular".equals(var_status) || "Silver".equals(var_status)
                || "Gold".equals(var_status) || "Platinum".equals(var_status)){
                    customer = dao.getCustomerByMembershipStatus(var_status);
                }
                else{
                    customer = dao.getAllCustomers();
                }
        } catch(SQLException e){
            e.printStackTrace();
            comment = "could not load customer: " + e.getMessage();
        }

        if(!comment.isEmpty()){
    %>
            <p><%= comment %></p>
    <%
        } else if (customer.isEmpty()){
    %>
            <p>No customers found></p>
    <%
        } else{
    %>          
    <table>
        <tr>
            <th>Customer Id</th>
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
            for(int i = 0; i < customer.size(); i++){
                Customer c = customer.get(i);

                String middle = "";
                if(c.getmiddle_name() != null && !c.getmiddle_name().isEmpty()){
                    middle = c.getmiddle_name() + " ";
                }
                int age = java.time.Period.between(c.getbirthday().toLocalDate(), java.time.LocalDate.now()).getYears();
    %>      
            <tr>
                <td><%= c.getcustomer_id() %></td>
                <td><%= c.getfirst_name() %> <%= middle %><%= c.getlast_name() %></td>
                <td><%= c.getphone_number() %></td>
                <td><%= c.getemail() %></td>
                <td><%= c.getpassport_number() %></td>
                <td><%= c.getnationality() %></td>
                <td><%= c.getbirthday() %></td>
                <td><%= age %></td>
                <td><%= c.getmembership_status() %></td>
            </tr>
    <%
            }
        }
    %>
    </table>

    <form action="view_customer.jsp">
        <button type="submit">Back</button><br>
    </form>
</body>
</html>