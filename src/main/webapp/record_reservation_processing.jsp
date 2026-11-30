<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.model.Reservation, com.dao.ReservationDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    int code = -5;
    Reservation r = new Reservation();
    String result="";

    try{
        String var_customer_id    = request.getParameter("customer_id");
        String var_flight_code    = request.getParameter("flight_code");
        String var_seat_code      = request.getParameter("seat_code");
        String var_travel_class   = request.getParameter("travel_class");
        String var_payment_status = request.getParameter("payment_status");

        if (var_customer_id != null && var_flight_code != null
                    && var_seat_code != null && var_travel_class != null) {
                r.setcustomer_id(Integer.parseInt(var_customer_id.trim()));
                r.setflight_code(var_flight_code);
                r.setseat_code(var_seat_code);
                r.settravel_class(var_travel_class);
                r.setpayment_status(var_payment_status);
                code = new ReservationDAO().addReservation(r);
        }
    } catch (NumberFormatException e) {
        code = -5;
    } catch (Exception e) {
        e.printStackTrace();    // database error: the details are in the server log
        code = 0;               
    }

    if(code == 1){
        result = "success";
    }
    else if(code == -1){
        result = "customer_not_found";
    }
    else if(code == -2){
        result = "flight_closed";
    }
    else if(code == -3){
        result = "flight_full";
    }
    else if(code == -4){
        result = "seat_taken";
    }
    else if(code == -5){
        result = "missing";
    }
    else{
        result = "failed";
    }

    if(code == 1){
        String cost = String.format(java.util.Locale.US, "%.2f", r.getcost());
        response.sendRedirect("record_reservation.html?result=success&id=" + r.getbooking_number() + "&cost=" + cost);
    }
    else{
        response.sendRedirect("record_reservation.html?result=" + result);
    }
%>
