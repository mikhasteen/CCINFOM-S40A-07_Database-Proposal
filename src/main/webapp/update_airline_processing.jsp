<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.model.Airline" %>
<%@ page import="com.dao.AirlineDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    String var_airline_code = request.getParameter("airline_code");
    String var_airline_name = request.getParameter("airline_name");
    String var_continent = request.getParameter("continent");
    String var_contact_no = request.getParameter("contact_no");
    String var_support_email = request.getParameter("support_email");
    String var_fleet_size = request.getParameter("fleet_size");
    String var_status = request.getParameter("status");

    String result = "";

    try {
        if (var_airline_code == null || var_airline_code.trim().isEmpty()
                || var_airline_name == null || var_airline_name.trim().isEmpty()
                || var_continent == null || var_continent.trim().isEmpty()
                || var_contact_no == null || var_contact_no.trim().isEmpty()
                || var_support_email == null || var_support_email.trim().isEmpty()
                || var_status == null || var_status.trim().isEmpty()) {
            result = "missing";
        } else {
            Integer fleetSizeObj = null;
            if (var_fleet_size != null && !var_fleet_size.trim().isEmpty()) {
                int parsedFleet = Integer.parseInt(var_fleet_size.trim());
                if (parsedFleet < 0) {
                    result = "invalid";
                } else {
                    fleetSizeObj = parsedFleet;
                }
            }

            if (result.isEmpty()) {
                AirlineDAO dao = new AirlineDAO();
                Airline existing = dao.getAirlineByCode(var_airline_code.trim());
                if (existing == null) {
                    result = "notfound";
                } else {
                    Airline airline = new Airline();
                    airline.airline_code = var_airline_code.trim();
                    airline.airline_name = var_airline_name.trim();
                    airline.continent = var_continent.trim();
                    airline.contact_no = var_contact_no.trim();
                    airline.support_email = var_support_email.trim();
                    airline.fleet_size = fleetSizeObj;
                    airline.status = var_status.trim();

                    boolean updated = dao.updateAirline(airline);
                    result = updated ? "success" : "failed";
                }
            }
        }
    } catch (NumberFormatException e) {
        result = "invalid";
    } catch (SQLException e) {
        e.printStackTrace();
        result = "failed";
    }

    response.sendRedirect("update_airline.jsp?result=" + result);
%>
