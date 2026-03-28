<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.expense.util.DBConnection" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");

    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String recordId = request.getParameter("id");

    if (recordId == null || recordId.trim().isEmpty()) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String title = "";
    String amount = "";
    String category = "";
    String expenseDate = "";
    String description = "";

    try {
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM expense_records WHERE record_id=? AND user_id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, Integer.parseInt(recordId));
        ps.setInt(2, userId);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            title = rs.getString("title");
            amount = rs.getString("amount");
            category = rs.getString("category");
            expenseDate = rs.getString("expense_date");
            description = rs.getString("description");
        } else {
            rs.close();
            ps.close();
            con.close();
            response.sendRedirect("dashboard.jsp");
            return;
        }

        rs.close();
        ps.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Expense - Expense Tracker</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body class="dashboard-page">

    <div class="form-wrapper">
        <div class="form-box">
            <h2>Edit Expense</h2>
            <p class="form-subtitle">Update your saved expense details</p>

            <form action="updateExpense" method="post">
                <input type="hidden" name="recordId" value="<%= recordId %>">

                <input type="text" name="title" value="<%= title %>" placeholder="Expense Title" required>

                <input type="number" step="0.01" name="amount" value="<%= amount %>" placeholder="Amount" required>

                <select name="category" required>
                    <option value="">Select Category</option>
                    <option value="Food" <%= "Food".equals(category) ? "selected" : "" %>>Food</option>
                    <option value="Travel" <%= "Travel".equals(category) ? "selected" : "" %>>Travel</option>
                    <option value="Shopping" <%= "Shopping".equals(category) ? "selected" : "" %>>Shopping</option>
                    <option value="Bills" <%= "Bills".equals(category) ? "selected" : "" %>>Bills</option>
                    <option value="Health" <%= "Health".equals(category) ? "selected" : "" %>>Health</option>
                    <option value="Entertainment" <%= "Entertainment".equals(category) ? "selected" : "" %>>Entertainment</option>
                </select>

                <input type="date" name="expenseDate" value="<%= expenseDate %>" required>

                <textarea name="description" placeholder="Description"><%= description %></textarea>

                <button type="submit">Update Expense</button>
            </form>

            <div class="form-footer">
                <a href="dashboard.jsp">Back to Dashboard</a>
            </div>
        </div>
    </div>

</body>
</html>