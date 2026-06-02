<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>User Login</title>
    <style>
        body { font-family: sans-serif; margin: 24px; }
        label { display: inline-block; width: 90px; }
        input[type=text], input[type=password] { padding: 4px; }
    </style>
</head>
<body>
    <h2>User Login</h2>
    <form action="login_do.jsp" method="post" autocomplete="off">
        <p><label for="username">Username:</label>
           <input id="username" type="text" name="username" required maxlength="50"></p>
        <p><label for="password">Password:</label>
           <input id="password" type="password" name="password" required maxlength="100"></p>
        <p><input type="submit" value="Login"></p>
    </form>
    <p>No account? <a href="register.jsp">Register here</a>.</p>
</body>
</html>
