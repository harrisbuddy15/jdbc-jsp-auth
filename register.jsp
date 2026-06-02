<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>
    <title>User Register</title>
    <style>
        body { font-family: sans-serif; margin: 24px; }
        label { display: inline-block; width: 120px; }
        input { padding: 4px; }
    </style>
    <script>
        function validateForm() {
            const f = document.forms["regForm"];
            if (!f.username.value.trim() || !f.password.value || !f.chinese_name.value.trim()) {
                alert("Username, Password and Chinese Name cannot be empty!");
                return false;
            }
            if (f.password.value.length < 6) {
                alert("Password must be at least 6 characters!");
                return false;
            }
            if (f.age.value && (isNaN(f.age.value) || f.age.value < 0 || f.age.value > 150)) {
                alert("Age must be a number between 0 and 150.");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <h2>User Registration</h2>
    <form name="regForm" action="register_do.jsp" method="post" onsubmit="return validateForm()" autocomplete="off">
        <p><label for="username">Username:</label>
           <input id="username" type="text" name="username" required maxlength="50"></p>
        <p><label for="password">Password:</label>
           <input id="password" type="password" name="password" required minlength="6" maxlength="100"></p>
        <p><label for="chinese_name">Chinese Name:</label>
           <input id="chinese_name" type="text" name="chinese_name" required maxlength="50"></p>
        <p><label for="gender">Gender:</label>
           <select id="gender" name="gender">
               <option value="">--</option>
               <option value="Male">Male</option>
               <option value="Female">Female</option>
               <option value="Other">Other</option>
           </select></p>
        <p><label for="age">Age:</label>
           <input id="age" type="number" name="age" min="0" max="150"></p>
        <p><label for="email">Email:</label>
           <input id="email" type="email" name="email" maxlength="100"></p>
        <p><input type="submit" value="Register"></p>
    </form>
    <p>Already registered? <a href="login.jsp">Log in</a>.</p>
</body>
</html>
