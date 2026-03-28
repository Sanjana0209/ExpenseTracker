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
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Category Report - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body class="dashboard-page">

    <section class="dash-hero">
        <div class="dash-container dash-hero-inner">
            <div>
                <span class="dash-badge">Expense Analytics</span>
                <h1 class="dash-title">Category Report</h1>
                <p class="dash-text">View category-wise totals for your recorded expenses.</p>
            </div>

            <div class="dash-actions">
                <a href="dashboard.jsp" class="dash-btn dash-btn-primary">Dashboard</a>
                <a href="logout" class="dash-btn dash-btn-danger">Logout</a>
            </div>
        </div>
    </section>

    <main class="dash-container dash-main">
        <section class="dash-panel">
            <div class="dash-panel-head">
                <h3>Category-wise Expense Summary</h3>
                <p>User: <strong><%= userName %></strong></p>
            </div>

            <div class="table-responsive">
                <table class="dash-table">
                    <tr>
                        <th>Category</th>
                        <th>Total Amount</th>
                    </tr>

                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            String sql = "SELECT category, SUM(amount) AS total_amount FROM expense_records WHERE user_id=? GROUP BY category";
                            PreparedStatement ps = con.prepareStatement(sql);
                            ps.setInt(1, userId);
                            ResultSet rs = ps.executeQuery();

                            boolean found = false;

                            while (rs.next()) {
                                found = true;
                                String category = rs.getString("category");
                                String icon = "📌";

                                if ("Food".equalsIgnoreCase(category)) {
                                    icon = "🍔";
                                } else if ("Travel".equalsIgnoreCase(category)) {
                                    icon = "🚌";
                                } else if ("Shopping".equalsIgnoreCase(category)) {
                                    icon = "🛍️";
                                } else if ("Bills".equalsIgnoreCase(category)) {
                                    icon = "💡";
                                } else if ("Health".equalsIgnoreCase(category)) {
                                    icon = "💊";
                                } else if ("Entertainment".equalsIgnoreCase(category)) {
                                    icon = "🎬";
                                }
                    %>
                    <tr>
                        <td><span class="dash-pill"><%= icon %> <%= category %></span></td>
                        <td class="dash-amount-cell">&#8377; <%= rs.getBigDecimal("total_amount") %></td>
                    </tr>
                    <%
                            }

                            if (!found) {
                    %>
                    <tr>
                        <td colspan="2" class="dash-empty">No category data found.</td>
                    </tr>
                    <%
                            }

                            rs.close();
                            ps.close();
                            con.close();
                        } catch (Exception e) {
                    %>
                    <tr>
                        <td colspan="2" class="dash-empty">Error loading category report: <%= e.getMessage() %></td>
                    </tr>
                    <%
                        }
                    %>
                </table>
            </div>
        </section>
    </main>

</body>
</html>