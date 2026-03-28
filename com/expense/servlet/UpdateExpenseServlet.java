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

@WebServlet("/updateExpense")
public class UpdateExpenseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String recordId = request.getParameter("recordId");
        String title = request.getParameter("title");
        String amount = request.getParameter("amount");
        String category = request.getParameter("category");
        String expenseDate = request.getParameter("expenseDate");
        String description = request.getParameter("description");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE expense_records SET title=?, amount=?, category=?, expense_date=?, description=? WHERE record_id=? AND user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, amount);
            ps.setString(3, category);
            ps.setString(4, expenseDate);
            ps.setString(5, description);
            ps.setInt(6, Integer.parseInt(recordId));
            ps.setInt(7, userId);

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("dashboard.jsp?msg=updated");
            } else {
                response.sendRedirect("dashboard.jsp?msg=updatefailed");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?msg=error");
        }
    }
}