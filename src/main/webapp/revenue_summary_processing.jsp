<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.math.BigDecimal, java.text.NumberFormat, java.util.Locale" %>
<%@ page import="com.dao.ReportDAO, com.model.RevenueSummary" %>
<%
    String travelClass = request.getParameter("travel_class");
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
    <title>Revenue Summary Report Results</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .report-card {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            max-width: 1000px;
            width: 100%;
            margin: 0 auto;
        }
        .report-toolbar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 18px;
        }
        .filter-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 999px;
            background: #eef4ff;
            font-weight: 600;
        }
        .table-wrap {
            overflow-x: auto;
        }
        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }
        .report-table th,
        .report-table td {
            padding: 12px 14px;
            border-bottom: 1px solid #e2e8f0;
            text-align: left;
        }
        .report-table th {
            font-weight: 700;
        }
        .report-table tbody tr:hover {
            background-color: #f8fafc;
        }
        .num {
            text-align: right !important;
            font-variant-numeric: tabular-nums;
        }
        .error-box {
            color: #991b1b;
            background: #fef2f2;
            border: 1px solid #fecaca;
            padding: 14px 16px;
            border-radius: 8px;
        }
        .empty-state {
            padding: 20px;
            text-align: center;
            color: #475569;
        }
    </style>
</head>
<body>
    <header class="header">
        <div class="left-navbar">
            <h2><i class="fa-solid fa-plane"></i> Flight Booking</h2>
        </div>

        <div class="right-navbar">
            <a href="customer.html">Customer</a>
            <a href="reservation.html">Reservation</a>
            <a href="flight.html">Flight</a>
            <a href="airline.html">Airline</a>
            <a href="reports.html">Reports</a>
        </div>
    </header>

    <div class="background">
        <img src="images/plane_background.png" alt="Plane Flying">
    </div>

    <div class="view-management">
        <h2 class="page-title">Revenue Summary Report</h2>

        <div class="report-card">
            <div class="report-toolbar">
                <div>
                    <strong>Travel Class Filter:</strong>
                    <span class="filter-badge"><%= travelClass %></span>
                </div>
                <div class="form-actions">
                    <a href="revenue_summary.jsp" class="form-btn secondary">Change Filter</a>
                    <a href="reports.html" class="form-btn">Back to Reports</a>
                </div>
            </div>

            <% if (errorMessage != null) { %>
                <div class="error-box">
                    <strong>Error loading report:</strong> <%= errorMessage %>
                </div>
            <% } else if (rows == null || rows.isEmpty()) { %>
                <p class="empty-state">No revenue records found for the selected filter.</p>
            <% } else { %>
                <div class="table-wrap">
                    <table class="report-table">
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
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
