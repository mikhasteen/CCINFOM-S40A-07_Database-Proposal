<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.ReservationDAO" %>
<%@ page import="com.model.Reservation" %>

<%
    request.setCharacterEncoding("UTF-8");

    String var_booking_number = request.getParameter("booking_number");
    String var_seat_code      = request.getParameter("seat_code");
    String var_travel_class   = request.getParameter("travel_class");
    String var_payment_status = request.getParameter("payment_status");
    String var_booking_status = request.getParameter("booking_status");

    int code = -5;
    int booking_number = 0;
    String result = "";

    try{
        if (var_booking_number != null && var_seat_code != null
                    && var_travel_class != null && var_booking_status != null) {
                
                Reservation r = new Reservation();
                booking_number = Integer.parseInt(var_booking_number.trim());

                r.setbooking_number(booking_number);
                r.setseat_code(var_seat_code);
                r.settravel_class(var_travel_class);
                r.setpayment_status(var_payment_status);
                r.setbooking_status(var_booking_status);

                code = new ReservationDAO().updateReservation(r);   // called ONCE
        }
    } catch(NumberFormatException e){
        code = -5;
    } catch(Exception e){
        e.printStackTrace();
        code = 0;       // database error: the details are in the server log
    }

    if(code == 1){
        result = "success";
    }
    else if(code == -1){
        result = "not_found";
    }
    else if(code == -2){
        result = "flight_locked";
    }
    else if(code == -4){
        result = "seat_taken";
    }
    else if(code == -5){
        result = "missing";
    }
    else if(code == -6){
        result = "no_pending";
    }
    else if(code == -7){
        result = "cancelled";
    }
    else if(code == -8){
        result = "class_locked";
    }
    else{
        result = "failed";
    }

    if(code == 1){
        response.sendRedirect("update_reservation.jsp?result=success&id=" + booking_number);
    }
    else{
        response.sendRedirect("update_reservation.jsp?result=" + result);
    }
%>