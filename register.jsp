<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Secure Registration</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body>
    <div class="form-wrapper">
        <div class="form-box">
            <h2>Register</h2>
            <p class="form-subtitle">Create your secure finance account</p>

            <%
                String msg = request.getParameter("msg");
                if ("failed".equals(msg)) {
            %>
                <p class="error">Registration failed.</p>
            <%
                } else if ("error".equals(msg)) {
            %>
                <p class="error">Something went wrong.</p>
            <%
                }
            %>

            <form action="register" method="post">
                <input type="text" name="fullName" placeholder="Full Name" required>
                <input type="email" name="email" placeholder="Email Address" required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit">Register</button>
            </form>

            <div class="form-footer">
                Already have an account? <a href="login.jsp">Login</a>
            </div>
        </div>
    </div>
</body>
</html>