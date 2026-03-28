package com.expense.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.expense.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/addExpense")
public class AddExpenseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String title = request.getParameter("title");
        String amount = request.getParameter("amount");
        String category = request.getParameter("category");
        String expenseDate = request.getParameter("expenseDate");
        String description = request.getParameter("description");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO expense_records(user_id, title, amount, category, expense_date, description) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setString(3, amount);
            ps.setString(4, category);
            ps.setString(5, expenseDate);
            ps.setString(6, description);

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("dashboard.jsp?msg=added");
            } else {
                response.sendRedirect("addExpense.jsp?msg=failed");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addExpense.jsp?msg=error");
        }
    }
}