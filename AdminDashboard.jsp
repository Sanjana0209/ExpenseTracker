<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.expense.util.DBConnection" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");
    String role = (String) session.getAttribute("userRole");

    if (userId == null || role == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int totalUsers = 0;
    int totalExpenses = 0;

    try {
        Connection con = DBConnection.getConnection();

        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM users");
        if (rs1.next()) totalUsers = rs1.getInt(1);

        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM expense_records");
        if (rs2.next()) totalExpenses = rs2.getInt(1);

        rs1.close();
        rs2.close();
        st.close();
        con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">

<style>
.admin-header {
    background: linear-gradient(135deg,#0f172a,#1e293b,#2563eb);
    padding: 30px;
    color: white;
    border-radius: 20px;
    margin-bottom: 25px;
}

.admin-header h2 {
    margin: 0;
    font-size: 32px;
}

.admin-header p {
    margin-top: 8px;
    color: #dbeafe;
}

.admin-cards {
    display: flex;
    gap: 20px;
    margin-bottom: 25px;
    flex-wrap: wrap;
}

.admin-card {
    flex: 1;
    min-width: 220px;
    padding: 20px;
    border-radius: 18px;
    color: white;
    font-weight: 600;
    text-align: center;
}

.card-blue { background: linear-gradient(135deg,#2563eb,#1d4ed8); }
.card-green { background: linear-gradient(135deg,#10b981,#059669); }

.admin-card h3 {
    font-size: 28px;
    margin: 10px 0;
}

.table-card {
    background: white;
    padding: 20px;
    border-radius: 18px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

.table-card h3 {
    margin-bottom: 16px;
    color: #0f172a;
}

.table-card table {
    width: 100%;
    border-collapse: collapse;
}

.table-card th {
    background: #2563eb;
    color: white;
    padding: 12px;
    text-align: left;
}

.table-card td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
}

.table-card tr:hover {
    background: #f3f6ff;
}

.logout-btn {
    float: right;
    background: #ef4444;
    padding: 8px 14px;
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
}

.logout-btn:hover {
    background: #dc2626;
    color: white;
}
</style>
</head>

<body class="dashboard-page">

<div class="dashboard-shell">

    <div class="admin-header">
        <a href="logout" class="logout-btn">Logout</a>
        <h2>Admin Dashboard</h2>
        <p>System overview and user management</p>
    </div>

    <div class="admin-cards">
        <div class="admin-card card-blue">
            Total Users
            <h3><%= totalUsers %></h3>
        </div>

        <div class="admin-card card-green">
            Total Expenses
            <h3><%= totalExpenses %></h3>
        </div>
    </div>

    <div class="table-card">
        <h3>Registered Users</h3>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Role</th>
            </tr>

            <%
                try {
                    Connection con = DBConnection.getConnection();
                    String sql = "SELECT * FROM users ORDER BY id DESC";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("full_name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("role") %></td>
            </tr>
            <%
                    }

                    rs.close();
                    ps.close();
                    con.close();
                } catch (Exception e) {
                    out.println("<tr><td colspan='4'>Error loading users</td></tr>");
                }
            %>
        </table>
    </div>

</div>

</body>
</html>