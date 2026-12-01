<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.math.BigDecimal, java.text.NumberFormat, java.util.Locale" %>
<%@ page import="com.dao.ReportDAO, com.model.RevenueSummary" %>
<%
    String travelClass = request.getParameter("travelClass");
    if (travelClass == null || travelClass.trim().isEmpty()) {
        travelClass = "View All";
    } else {
        travelClass = travelClass.trim();
    }

    ReportDAO dao = new ReportDAO();
    List<RevenueSummary> rows = null;
    String errorMessage = null;

    try {
        rows = dao.getMonthlyRevenueSummary(travelClass);
    } catch (Exception e) {
        errorMessage = e.getMessage();
    }

    NumberFormat currencyFmt = NumberFormat.getNumberInstance(Locale.US);
    currencyFmt.setMinimumFractionDigits(2);
    currencyFmt.setMaximumFractionDigits(2);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Revenue Summary Report Results</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #ccc; padding: 10px 12px; text-align: left; }
        th { background-color: #f4f6f8; }
        .num { text-align: right; }
        .error { color: #b00020; background: #fdecea; padding: 12px; border-radius: 4px; }
        .empty { color: #555; margin-top: 12px; }
    </style>
</head>
<body>
    <div class="top-bar">
        <div>
            <h2>Revenue Summary Report</h2>
            <p><strong>Travel Class Filter:</strong> <%= travelClass %></p>
        </div>
        <div>
            <a href="revenue_summary.jsp">Change Filter</a> |
            <a href="reports.html">Back to Reports</a>
        </div>
    </div>

    <% if (errorMessage != null) { %>
        <div class="error">
            <strong>Error loading report:</strong> <%= errorMessage %>
        </div>
    <% } else if (rows == null || rows.isEmpty()) { %>
        <p class="empty">No revenue records found for the selected filter.</p>
    <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>Month</th>
                    <th>Travel Class</th>
                    <th class="num">Class Revenue</th>
                    <th class="num">Monthly Total</th>
                </tr>
            </thead>
            <tbody>
            <%
                for (RevenueSummary r : rows) {
                    String monthVal = r.getmonth();
                    String classVal = r.gettravel_class();
                    BigDecimal classRev = r.getclass_revenue();
                    BigDecimal monthTot = r.getmonthly_total();
            %>
                <tr>
                    <td><%= monthVal != null ? monthVal : "" %></td>
                    <td><%= classVal != null ? classVal : "" %></td>
                    <td class="num"><%= classRev != null ? currencyFmt.format(classRev) : "0.00" %></td>
                    <td class="num"><%= monthTot != null ? currencyFmt.format(monthTot) : "0.00" %></td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <% } %>
</body>
</html>