<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.dao.ReservationDAO" %>
<%@ page import="com.model.Reservation" %>
<%@ page import="java.sql.SQLException" %>

<%
    request.setCharacterEncoding("UTF-8");

    String result ="";

    try {
        String var_booking_number = request.getParameter("booking_number");

        if (var_booking_number == null || var_booking_number.trim().isEmpty()) {
            result = "missing";
        } else {
            int booking_number = Integer.parseInt(var_booking_number.trim());
            ReservationDAO dao = new ReservationDAO();

            Reservation r = dao.getReservationByBookingNumber(booking_number);

            if (r == null) {
                result = "not_found";
            } else {
                boolean delete = dao.deleteReservation(booking_number);
                if(delete){
                    result = "success";
                }
                else{
                    result = "failed";
                }
            }
        }
    } catch (NumberFormatException e) {
        result = "invalid";
    } catch (SQLException e) {
        e.printStackTrace();
        result = "failed";
    }

    response.sendRedirect("delete_reservation.jsp?result=" + result);
    
%>