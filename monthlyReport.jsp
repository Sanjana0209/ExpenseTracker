<%@ page import="java.sql.*" %>
<%@ page import="com.expense.util.DBConnection" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Monthly Report</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body class="page-bg">
<div class="container py-4">
    <h2 class="text-primary mb-4">Monthly Expense Report</h2>
    <table class="table table-bordered">
        <tr>
            <th>Month</th>
            <th>Total Expense</th>
        </tr>
        <%
            try {
                Connection con = DBConnection.getConnection();
                String sql = "SELECT DATE_FORMAT(expense_date, '%M %Y') AS month_name, SUM(amount) AS total_amount " +
                             "FROM expense_records WHERE user_id=? GROUP BY YEAR(expense_date), MONTH(expense_date) " +
                             "ORDER BY YEAR(expense_date) DESC, MONTH(expense_date) DESC";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("month_name") %></td>
            <td>₹ <%= rs.getBigDecimal("total_amount") %></td>
        </tr>
        <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='2'>Error loading report</td></tr>");
            }
        %>
    </table>
</div>
</body>
</html>