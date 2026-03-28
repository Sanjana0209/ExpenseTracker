<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Secure Login</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css">
</head>
<body>
    <div class="form-wrapper">
        <div class="form-box">
            <h2>Login</h2>
            <p class="form-subtitle">Access your secure expense tracker account</p>

            <%
                String msg = request.getParameter("msg");
                if ("registered".equals(msg)) {
            %>
                <p class="success">Registration successful. Please login.</p>
            <%
                } else if ("invalid".equals(msg)) {
            %>
                <p class="error">Invalid email or password.</p>
            <%
                } else if ("error".equals(msg)) {
            %>
                <p class="error">Something went wrong.</p>
            <%
                }
            %>

            <form action="login" method="post">
                <input type="email" name="email" placeholder="Email Address" required>
                <input type="password" name="password" placeholder="Password" required>
                <button type="submit">Login</button>
            </form>

            <div class="form-footer">
                New user? <a href="register.jsp">Register</a>
            </div>
        </div>
    </div>
</body>
</html>