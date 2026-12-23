<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("adminId") != null) {
        response.sendRedirect(request.getContextPath() + "/viewStudents");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login - Student Management System</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .login-container {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-card {
            width: 100%;
            max-width: 420px;
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 12px 40px rgba(26,48,82,0.10);
        }

        .login-card h1 {
            color: #172b4d;
            margin-bottom: 10px;
        }

        .login-card p {
            color: #8490a3;
            margin-bottom: 28px;
        }

        .login-card input {
            width: 100%;
            padding: 13px;
            border: 1px solid #dce2ed;
            border-radius: 8px;
            margin-top: 8px;
            box-sizing: border-box;
        }

        .login-card button {
            width: 100%;
            padding: 14px;
            background: #173b70;
            color: white;
            border: none;
            border-radius: 8px;
            margin-top: 20px;
            cursor: pointer;
            font-weight: bold;
        }

        .login-error {
            background: #fff0f0;
            color: #c03939;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
        }
    </style>
</head>
<body>

<div class="login-container">
    <div class="login-card">

        <h1>Admin Login</h1>
        <p>Sign in to manage student records.</p>

        <% if ("1".equals(request.getParameter("error"))) { %>
            <div class="login-error">
                Invalid username or password.
            </div>
        <% } %>

        <form action="login" method="post">

            <label>Username</label>
            <input type="text" name="username"
                   required maxlength="50" autocomplete="username">

            <label>Password</label>
            <input type="password" name="password"
                   required autocomplete="current-password">

            <button type="submit">Login</button>

        </form>

        <div style="text-align:center; margin-top:20px;">
    <a href="<%= request.getContextPath() %>/index.jsp"style="text-decoration:none; color:#2563eb; font-weight:600;">← Back to Home</a>
        </div>

    </div>
</div>

</body>
</html>