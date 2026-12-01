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

    <div class="update-management">
        <h2 class="page-title">Update Customer</h2>
        
        <form action="update_customer_processing.jsp" method="post" class="form-card">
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

                <div class="form-group full">
                    <label for="phone_number">Phone Number (leave blank to keep current)</label>
                <div class="phone-row">
                    <select id="country_code" name="country_code">
                        <option value ="" disabled selected> -- Country Code -- </option>
                        <option value = "+63">Philippines (+63)</option>
                        <option value = "+1">United States (+1)</option>
                        <option value = "+91">India (+91)</option>
                        <option value = "+86">China (+86)</option>
                        <option value = "+44">United Kingdom (+44)</option>
                        <option value = "+46">Sweden (+46)</option>
                        <option value = "+33">France (+33)</option>
                    </select>
                    <input  type="tel" id="phone_number" name="phone_number" minlength="7" maxlength="12"
                                    pattern="[0-9]{7,12}" placeholder="9171234567">
                </div>
            </div>

            <div class="form-group full">
                <label for="email">Email (leave blank to keep current)</label>
                <input type="email" id="email" name="email" placeholder="sample@example.com">
            </div>

            <div class="form-group full">
                <label for="membership_status">Membership Status (leave blank to keep current)</label>
                <select id="membership_status" name="membership_status">
                    <option value ="" disabled selected> -- Option -- </option>
                    <option value="Regular">Regular</option>
                    <option value="Silver">Silver</option>
                    <option value="Gold">Gold</option>
                    <option value="Platinum">Platinum</option>
                </select>
            </div>
            </div>

            <div class="form-actions">
                <a href="customer.html" class="form-btn secondary">Back</a>
                <button type="submit" class="form-btn">Update Customer</button>
            </div>
        </form>
    </div>

    <div id="toast" class="toast"></div>
    <script>
        const params = new URLSearchParams(window.location.search);
        const result = params.get("result");

        const message ={
            success: "Customer update successfully",
            missing: "Plese fill in all required fields",
            invalid: "Invalid customer",
            notfound: "Customer not found",
            nochange: "nothing to update",
            phone: "Invalid phone number",
            email: "Invalid email format",
            membership: "Invalid membership status",
            dup_email: "This email already exist",
            dup_phone: "This phone number already exist",
            dup: "This record already exists",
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

            history.replaceState(null, " ", "record_customer.html");
        }
    </script>
</body>
</html>