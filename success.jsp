<%@ page import="java.sql.*" %>
<%@ page import="util.DBUtil" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");

String cname = (String) session.getAttribute("chinese_name");
if (cname == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<html>
<head>
    <title>Success Page</title>
    <style>
        body { font-family: sans-serif; margin: 24px; }
        table { border-collapse: collapse; margin-top: 12px; }
        th, td { border: 1px solid #888; padding: 6px 10px; }
        th { background: #eee; }
        .err { color: #b00; }
    </style>
</head>
<body>

<h2>Login Successful</h2>
<h3>Welcome, <%= HtmlUtil.escape(cname) %></h3>

<p>
    <a href="logout.jsp">Log out</a>
</p>

<%
try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps = conn.prepareStatement(
             "SELECT id, username, chinese_name, gender, age, email FROM users ORDER BY id ASC");
     ResultSet rs = ps.executeQuery()) {
%>
    <h3>User List</h3>
    <table>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Chinese Name</th>
            <th>Gender</th>
            <th>Age</th>
            <th>Email</th>
        </tr>
<%
    while (rs.next()) {
        int age = rs.getInt("age");
        boolean ageNull = rs.wasNull();
%>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= HtmlUtil.escape(rs.getString("username")) %></td>
            <td><%= HtmlUtil.escape(rs.getString("chinese_name")) %></td>
            <td><%= HtmlUtil.escape(rs.getString("gender")) %></td>
            <td><%= ageNull ? "" : age %></td>
            <td><%= HtmlUtil.escape(rs.getString("email")) %></td>
        </tr>
<%
    }
%>
    </table>
<%
} catch (SQLException e) {
    e.printStackTrace();
%>
    <p class="err">A database error occurred while loading users.</p>
<%
}
%>

<br>
<a href="login.jsp">Back to Login</a>

</body>
</html>
