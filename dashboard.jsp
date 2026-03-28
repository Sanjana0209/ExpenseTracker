<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.expense.util.DBConnection" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    double totalAmount = 0;
    int totalRecords = 0;
    double foodAmount = 0;
    double travelAmount = 0;
    double shoppingAmount = 0;
    double otherAmount = 0;

    List<String> labels = new ArrayList<String>();
    List<Double> values = new ArrayList<Double>();

    try {
        Connection con = DBConnection.getConnection();

        String summary = "SELECT COUNT(*) AS total_records, IFNULL(SUM(amount),0) AS total_amount FROM expense_records WHERE user_id=?";
        PreparedStatement ps1 = con.prepareStatement(summary);
        ps1.setInt(1, userId);
        ResultSet rs1 = ps1.executeQuery();

        if (rs1.next()) {
            totalRecords = rs1.getInt("total_records");
            totalAmount = rs1.getDouble("total_amount");
        }

        rs1.close();
        ps1.close();

        String chartSql = "SELECT category, SUM(amount) AS total FROM expense_records WHERE user_id=? GROUP BY category";
        PreparedStatement ps2 = con.prepareStatement(chartSql);
        ps2.setInt(1, userId);
        ResultSet rs2 = ps2.executeQuery();

        while (rs2.next()) {
            String cat = rs2.getString("category");
            double amt = rs2.getDouble("total");

            labels.add(cat);
            values.add(amt);

            if ("Food".equalsIgnoreCase(cat)) {
                foodAmount = amt;
            } else if ("Travel".equalsIgnoreCase(cat)) {
                travelAmount = amt;
            } else if ("Shopping".equalsIgnoreCase(cat)) {
                shoppingAmount = amt;
            } else {
                otherAmount += amt;
            }
        }

        rs2.close();
        ps2.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    String topCategory = "Other";
    double maxAmount = otherAmount;

    if (foodAmount > maxAmount) {
        topCategory = "Food";
        maxAmount = foodAmount;
    }
    if (travelAmount > maxAmount) {
        topCategory = "Travel";
        maxAmount = travelAmount;
    }
    if (shoppingAmount > maxAmount) {
        topCategory = "Shopping";
        maxAmount = shoppingAmount;
    }

    StringBuilder labelJs = new StringBuilder();
    StringBuilder valueJs = new StringBuilder();

    for (int i = 0; i < labels.size(); i++) {
        if (i > 0) {
            labelJs.append(",");
            valueJs.append(",");
        }
        labelJs.append("'").append(labels.get(i)).append("'");
        valueJs.append(values.get(i));
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard - Expense Tracker</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>

<body class="dashboard-page">

<section class="pro-dash-hero">
    <div class="pro-dash-shell pro-dash-hero-inner">
        <div class="pro-dash-hero-left">
            <span class="pro-dash-badge">Expense Management Dashboard</span>
            <h1>Hello, <%= userName %></h1>
            <p>Monitor your spending, review category trends, and manage your financial records from one place.</p>
        </div>

        <div class="pro-dash-hero-actions">
            <a href="addExpense.jsp" class="pro-btn pro-btn-primary">+ Add Expense</a>
            <a href="categorizedExpenses.jsp" class="pro-btn pro-btn-light">Category Report</a>
            <a href="summaryReport.jsp" class="pro-btn pro-btn-light">Summary</a>
            <a href="logout" class="pro-btn pro-btn-danger">Logout</a>
        </div>
    </div>
</section>

<main class="pro-dash-shell pro-dash-main">

    <%
        String msg = request.getParameter("msg");
        if ("added".equals(msg)) {
    %>
        <p class="success">Expense added successfully.</p>
    <%
        } else if ("updated".equals(msg)) {
    %>
        <p class="success">Expense updated successfully.</p>
    <%
        } else if ("updatefailed".equals(msg)) {
    %>
        <p class="error">Expense update failed.</p>
    <%
        } else if ("deleted".equals(msg)) {
    %>
        <p class="success">Expense deleted successfully.</p>
    <%
        } else if ("deletefailed".equals(msg)) {
    %>
        <p class="error">Unable to delete expense.</p>
    <%
        } else if ("error".equals(msg)) {
    %>
        <p class="error">Something went wrong.</p>
    <%
        }
    %>

    <section class="pro-stat-grid">
        <div class="pro-stat-card stat-total">
            <span>Total Expenses</span>
            <h3>₹ <%= String.format("%.2f", totalAmount) %></h3>
            <small>Overall amount spent</small>
        </div>

        <div class="pro-stat-card stat-records">
            <span>Total Records</span>
            <h3><%= totalRecords %></h3>
            <small>Saved transactions</small>
        </div>

        <div class="pro-stat-card stat-food">
            <span>Food</span>
            <h3>₹ <%= String.format("%.2f", foodAmount) %></h3>
            <small>Meals and snacks</small>
        </div>

        <div class="pro-stat-card stat-travel">
            <span>Travel</span>
            <h3>₹ <%= String.format("%.2f", travelAmount) %></h3>
            <small>Transport costs</small>
        </div>
    </section>

    <section class="pro-dash-grid">
        <div class="pro-panel">
            <div class="pro-panel-head">
                <div>
                    <h3>Expense Distribution</h3>
                    <p>Category-wise spending overview</p>
                </div>
            </div>

            <div class="pro-chart-box">
                <canvas id="expenseChart"></canvas>
            </div>
        </div>

        <div class="pro-panel">
            <div class="pro-panel-head">
                <div>
                    <h3>Quick Insights</h3>
                    <p>Helpful summary of your data</p>
                </div>
            </div>

            <div class="pro-insight-list">
                <div class="pro-insight-item">
                    <span>Highest Category</span>
                    <strong><%= topCategory %></strong>
                </div>

                <div class="pro-insight-item">
                    <span>Highest Amount</span>
                    <strong>₹ <%= String.format("%.2f", maxAmount) %></strong>
                </div>

                <div class="pro-insight-item">
                    <span>Records Status</span>
                    <strong><%= totalRecords > 0 ? "Active" : "No Records" %></strong>
                </div>

                <div class="pro-insight-item">
                    <span>User</span>
                    <strong><%= userName %></strong>
                </div>
            </div>
        </div>
    </section>

    <section class="pro-panel">
        <div class="pro-panel-head">
            <div>
                <h3>Recent Expense Records</h3>
                <p>Your latest saved transactions</p>
            </div>
        </div>

        <div class="table-responsive">
            <table class="pro-table">
                <tr>
                    <th>Title</th>
                    <th>Amount</th>
                    <th>Category</th>
                    <th>Date</th>
                    <th>Description</th>
                    <th>Actions</th>
                </tr>

                <%
                    try {
                        Connection con = DBConnection.getConnection();
                        String sql = "SELECT * FROM expense_records WHERE user_id=? ORDER BY record_id DESC";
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
                    <td class="pro-title-cell"><%= rs.getString("title") %></td>
                    <td class="pro-amount-cell">₹ <%= rs.getBigDecimal("amount") %></td>
                    <td><span class="pro-category-pill"><%= icon %> <%= category %></span></td>
                    <td><%= rs.getDate("expense_date") %></td>
                    <td><%= rs.getString("description") %></td>
                    <td class="pro-action-cell">
                        <a href="editExpense.jsp?id=<%= rs.getInt("record_id") %>" class="edit-btn">Edit</a>
                        <a href="deleteExpense?id=<%= rs.getInt("record_id") %>" class="delete-btn"
                           onclick="return confirm('Delete this expense?');">Delete</a>
                    </td>
                </tr>
                <%
                        }

                        if (!found) {
                %>
                <tr>
                    <td colspan="6" class="pro-empty-row">No expense records found.</td>
                </tr>
                <%
                        }

                        rs.close();
                        ps.close();
                        con.close();
                    } catch (Exception e) {
                %>
                <tr>
                    <td colspan="6" class="pro-empty-row">Error: <%= e.getMessage() %></td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>
    </section>

</main>

<script>
const categoryLabels = [<%= labelJs.toString() %>];
const categoryValues = [<%= valueJs.toString() %>];
const totalChartValue = categoryValues.reduce((a, b) => a + b, 0);

const ctx = document.getElementById('expenseChart').getContext('2d');

new Chart(ctx, {
    type: 'doughnut',
    data: {
        labels: categoryLabels.length === 0 ? ['No Data'] : categoryLabels,
        datasets: [{
            data: categoryValues.length === 0 ? [1] : categoryValues,
            backgroundColor: categoryValues.length === 0
                ? ['#cbd5e1']
                : ['#2563eb', '#10b981', '#f59e0b', '#ef4444', '#8b5cf6', '#14b8a6'],
            borderColor: '#ffffff',
            borderWidth: 4,
            hoverOffset: 8
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        cutout: '62%',
        plugins: {
            legend: {
                position: 'bottom',
                labels: {
                    color: '#334155',
                    font: {
                        size: 13,
                        weight: '600'
                    },
                    usePointStyle: true,
                    pointStyle: 'circle',
                    padding: 16
                }
            }
        }
    }
});
</script>

</body>
</html>