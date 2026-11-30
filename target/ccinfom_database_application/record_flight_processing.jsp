<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.format.*" %>
<%@ page import="java.sql.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    String var_flight_code = request.getParameter("flight_code");
    String var_airline_code = var_flight_code.substring(0, 2);
    String var_origin = request.getParameter("origin");
    String var_destination = request.getParameter("destination");
    String var_departure = request.getParameter("departure");
    String var_arrival = request.getParameter("arrival");
    String str_base_fare = request.getParameter("base_fare");
    String str_capacity = request.getParameter("capacity");

    int status = -1;
    String result = "";

    try{
        //required fields

        if( var_flight_code == null || var_flight_code.isBlank() ||
            var_origin == null || var_origin.isBlank() ||
            var_destination == null || var_destination.isBlank() ||
            var_departure == null || var_departure.isBlank() ||
            var_arrival == null || var_arrival.isBlank() ||
            str_base_fare == null || str_base_fare.isBlank() ||
            str_capacity == null || str_capacity.isBlank() ){

                result="missing";
        }
        else{
            if(var_flight_code == null){
                result = "flight_code";
            }
            else if(var_origin == null){
                result = "origin";
            }
            else if(var_destination == null){
                result = "detination";
            }
            else if(var_arrival == null){
                result = "arrival";
            }
            else{
                
                double var_base_fare = Double.parseDouble(str_base_fare.trim());
                int var_capacity = Integer.parseInt(str_capacity.trim());

                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                var_departure = LocalDateTime.parse(var_departure).format(formatter);
                var_arrival = LocalDateTime.parse(var_arrival).format(formatter);

                Flight f = new Flight();
                f.setflight_code(var_flight_code.trim());
                f.setairline_code(var_airline_code);
                f.setorigin(var_origin.trim());
                f.setdestination(var_destination.trim());
                f.setdeparture(var_departure);
                f.setarrival(var_arrival);
                f.setbase_fare(var_base_fare);
                f.setcapacity(var_capacity);

                status = new FlightDAO().record_flight(f);
                if(status <= 0){
                    result = "failed";
                }
            }
        }
    } catch(NullPointerException e){
        result = "missing";
    } catch(SQLException e){
        e.printStackTrace();
        result = "failed";
    }

    if(status > 0) {
        response.sendRedirect("record_flight.html?result=success&id=" + status);
    } else {
        response.sendRedirect("record_flight.html?result=" + result);
    }
%>