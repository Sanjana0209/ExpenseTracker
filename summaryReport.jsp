<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.expense.util.DBConnection" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int totalRecords = 0;
    double totalSpent = 0.0;

    try {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT COUNT(*) AS total_records, SUM(amount) AS total_spent FROM expense_records WHERE user_id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            totalRecords = rs.getInt("total_records");
            totalSpent = rs.getDouble("total_spent");
        }

        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Summary Report - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body class="dashboard-page">

    <section class="dash-hero">
        <div class="dash-container dash-hero-inner">
            <div>
                <span class="dash-badge">Expense Analytics</span>
                <h1 class="dash-title">Summary Report</h1>
                <p class="dash-text">View overall statistics for your expense records.</p>
            </div>

            <div class="dash-actions">
                <a href="dashboard.jsp" class="dash-btn dash-btn-primary">Dashboard</a>
                <a href="logout" class="dash-btn dash-btn-danger">Logout</a>
            </div>
        </div>
    </section>

    <main class="dash-container dash-main">
        <section class="dash-cards">
            <div class="dash-card dash-card-blue">
                <h3>Total Records</h3>
                <p><%= totalRecords %></p>
                <span>Number of expense entries</span>
            </div>

            <div class="dash-card dash-card-green">
                <h3>Total Amount Spent</h3>
                <p>&#8377; <%= String.format("%.2f", totalSpent) %></p>
                <span>Overall spending summary</span>
            </div>
        </section>

        <section class="dash-panel">
            <div class="dash-panel-head">
                <h3>Summary Details</h3>
                <p>User: <strong><%= userName %></strong></p>
            </div>

            <div class="table-responsive">
                <table class="dash-table">
                    <tr>
                        <th>Metric</th>
                        <th>Value</th>
                    </tr>
                    <tr>
                        <td>Total Expense Entries</td>
                        <td><%= totalRecords %></td>
                    </tr>
                    <tr>
                        <td>Total Amount Spent</td>
                        <td class="dash-amount-cell">&#8377; <%= String.format("%.2f", totalSpent) %></td>
                    </tr>
                </table>
            </div>
        </section>
    </main>

</body>
</html>