<%
Integer userId = (Integer) session.getAttribute("userId");
if (userId == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Expense</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
    <script>
        function validateExpenseForm() {
            let title = document.forms["expenseForm"]["title"].value.trim();
            let amount = document.forms["expenseForm"]["amount"].value.trim();
            let category = document.forms["expenseForm"]["category"].value;
            let expenseDate = document.forms["expenseForm"]["expenseDate"].value;

            if (title === "") {
                alert("Please enter expense title.");
                return false;
            }
            if (amount === "" || parseFloat(amount) <= 0) {
                alert("Please enter valid amount.");
                return false;
            }
            if (category === "") {
                alert("Please select category.");
                return false;
            }
            if (expenseDate === "") {
                alert("Please select date.");
                return false;
            }
            return true;
        }
    </script>
</head>
<body class="page-bg">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8 col-sm-10">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">
                        <h2 class="text-center mb-4 text-primary">Add Expense</h2>
                        <form name="expenseForm" action="addExpense" method="post" onsubmit="return validateExpenseForm()">
                            <input type="text" class="form-control mb-3" name="title" placeholder="Expense Title" required>
                            <input type="number" step="0.01" class="form-control mb-3" name="amount" placeholder="Amount" required>

                            <select name="category" class="form-select mb-3" required>
                                <option value="">Select Category</option>
                                <option>Food</option>
                                <option>Travel</option>
                                <option>Shopping</option>
                                <option>Bills</option>
                                <option>Health</option>
                                <option>Entertainment</option>
                            </select>

                            <input type="date" class="form-control mb-3" name="expenseDate" required>
                            <textarea name="description" class="form-control mb-3" placeholder="Description"></textarea>
                            <button type="submit" class="btn btn-primary w-100">Save Expense</button>
                        </form>
                        <p class="text-center mt-3 mb-0">
                            <a href="dashboard.jsp">Back to Dashboard</a>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>