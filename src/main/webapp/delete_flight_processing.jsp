<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import = "com.model.Flight" %>
<%@ page import = "com.dao.FlightDAO" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    String var_flight_code = request.getParameter("flight_code");

    int status = -1;
    String result = "";

    try{
        if(var_flight_code == null || var_flight_code.isBlank()){
            result = "missing";
        }
        else{
            
            Flight f = new Flight();
            f.setflight_code(var_flight_code);

            status = new FlightDAO().delete_flight(f);

            if(status > 0)
            {
                result = "success";
            } else if (status == 0)
            {
                result = "failed";
            } else
            {
                result = "missing";
            }
        }
    } catch(NumberFormatException e){
        result = "invalid";
    } catch(SQLException e){
        e.printStackTrace();
        result = "failed";
    }

    response.sendRedirect("delete_flight.jsp?result=" + result);
%>