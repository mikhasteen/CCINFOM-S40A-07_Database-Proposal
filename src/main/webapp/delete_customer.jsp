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
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <header class = "header">
        <div class = "left-navbar">
            <a href="index.html">
                <h2><i class="fa-solid fa-plane"></i> Flight Booking</h2>
            </a>
        </div>

        <div class = "right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Reports</a>
        </div>
    </header>

    <div class = "background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <%
        List<Customer> customers = new CustomerDAO().getAllCustomers();
    %>

    <div class="delete-management">
        <h2 class="page-title">Delete Customer</h2>
        
        <form action="delete_customer_processing.jsp" method="post" class="form-card">
            <div class="form-grid">
                <div class="form-group full">
                    <label for="customer_id">Customer</label>
                    <select id="customer_id" name="customer_id" required>
                            <option value="" disabled selected> -- Select Customer --</option>
                            <% 
                                for(int i = 0; i < customers.size(); i++){
                                    Customer c = customers.get(i);
                                    String middle ="";
                                    if(c.getmiddle_name() != null && !c.getmiddle_name().isEmpty()){
                                        middle = c.getmiddle_name() + " ";
                                    }
                            %>
                                <option value="<%= c.getcustomer_id() %>">
                                    <%= c.getcustomer_id() %> - <%= c.getfirst_name() %> <%= middle %><%= c.getlast_name() %>
                                </option>
                            <%  
                                } 
                            %>
                        </select>
                </div>
            </div>

           <div class="form-actions">
                <a href="customer.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Delete Customer</button>
            </div>
        </form>
            <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message ={
            success: "Customer delete sucessful",
            missing: "Plese fill in all required fields",
            invalid: "Invalid customer",
            notfound: "Customer not found",
            inuse: "cannot delete this customer because they still have existing records",
            failed: "Could not save the customer"
        };

        if(result){
            const toast = document.getElementById("toast");
            let text = message[result];
            if(!text){
                text = "Something went wrong";
            }

            if(result == "success"){
                toast.classList.add("success");
            }
            else{
                toast.classList.add("error");
            }

            toast.textContent = text;
            toast.classList.add("show");

            setTimeout(function(){
                toast.classList.remove("show");
            }, 4000);

            history.replaceState(null, " ", "delete_customer.html");
        }
    </script>
</body>
</html>