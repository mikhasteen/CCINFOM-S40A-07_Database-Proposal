<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.dao.CustomerDAO" %>
<%@ page import = "com.model.Customer"%>
<%@ page import = "java.util.List"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Customer</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>
     <%
        List<Customer> customers = new CustomerDAO().getAllCustomers();
    %>
    <form action="update_customer_processing.jsp" method = "post">
        Customer Id:    <select id="customer_id" name="customer_id" required>
                            <option value="" disabled selected> -- Select Customer --</option>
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
        Phone Number:       <select id="country_code" name="country_code">
                                <option value ="" disabled selected> -- Country Code -- </option>
                                <option value = "+63">Philippines (+63)</option>
                                <option value = "+1">United States (+1)</option>
                                <option value = "+91">India (+91)</option>
                                <option value = "+86">China (+86)</option>
                                <option value = "+44">United Kingdom (+44)</option>
                                <option value = "+46">Sweden (+46)</option>
                            </select>
                            <input  type="tel" id="phone_number" name="phone_number" minlength="7" maxlength="12"
                                    pattern="[0-9]{7,12}" placeholder="9171234567"><br>
        Email:              <input type="text" id="email" name="email"
                                    placeholder="sampleemail@example.com"><br>
        Membership Status:  <select id="status" name="membership_status">
                                <option value ="" disabled selected> -- No Change -- </option>
                                <option value="Regular">Regular</option>
                                <option value="Silver">Silver</option>
                                <option value="Gold">Gold</option>
                                <option value="Platinum">Platinum</option>
                            </select></br>
        <input type="submit" value="Update Record"> 
    </form>

    <form action="customer.html">
        <button type="submit">Back to Customer</button>
    </form>
</body>
</html>