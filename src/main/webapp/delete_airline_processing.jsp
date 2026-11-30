<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.dao.AirlineDAO" %>
<%@ page import="com.model.Airline" %>

<%
    request.setCharacterEncoding("UTF-8");

    String var_airline_code = request.getParameter("airline_code");
    String result = "";

    try {
        if (var_airline_code == null || var_airline_code.trim().isEmpty()) {
            result = "missing";
        } else {
            AirlineDAO dao = new AirlineDAO();
            Airline existing = dao.getAirlineByCode(var_airline_code.trim());
            if (existing == null) {
                result = "notfound";
            } else {
                boolean deleted = dao.deleteAirline(var_airline_code.trim());
                result = deleted ? "success" : "failed";
            }
        }
    } catch (SQLIntegrityConstraintViolationException e) {
        result = "inuse";
    } catch (SQLException e) {
        e.printStackTrace();
        result = "failed";
    }

    response.sendRedirect("delete_airline.jsp?result=" + result);
%>
