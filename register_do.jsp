<%@ page import="java.sql.*" %>
<%@ page import="util.DBUtil" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");

String username     = request.getParameter("username");
String password     = request.getParameter("password");
String chinese_name = request.getParameter("chinese_name");
String gender       = request.getParameter("gender");
String ageStr       = request.getParameter("age");
String email        = request.getParameter("email");

// Server-side validation (client JS can be bypassed).
if (username == null || username.trim().isEmpty()
        || password == null || password.length() < 6
        || chinese_name == null || chinese_name.trim().isEmpty()) {
    out.println("<script>alert('Username, password (>=6 chars) and Chinese name are required.');history.back();</script>");
    return;
}

Integer age = null;
if (ageStr != null && !ageStr.trim().isEmpty()) {
    try {
        age = Integer.valueOf(ageStr.trim());
        if (age < 0 || age > 150) {
            out.println("<script>alert('Age must be between 0 and 150.');history.back();</script>");
            return;
        }
    } catch (NumberFormatException ex) {
        out.println("<script>alert('Age must be a number.');history.back();</script>");
        return;
    }
}

String checkSql  = "SELECT 1 FROM users WHERE username=?";
String insertSql = "INSERT INTO users(username,password,chinese_name,gender,age,email) VALUES(?,?,?,?,?,?)";

try (Connection conn = DBUtil.getConnection()) {

    try (PreparedStatement check = conn.prepareStatement(checkSql)) {
        check.setString(1, username);
        try (ResultSet rs = check.executeQuery()) {
            if (rs.next()) {
                out.println("<script>alert('Username already taken.');history.back();</script>");
                return;
            }
        }
    }

    try (PreparedStatement ps = conn.prepareStatement(insertSql)) {
        ps.setString(1, username);
        ps.setString(2, password);
        ps.setString(3, chinese_name);
        ps.setString(4, gender);
        if (age == null) {
            ps.setNull(5, Types.INTEGER);
        } else {
            ps.setInt(5, age);
        }
        ps.setString(6, email);

        int rows = ps.executeUpdate();
        if (rows > 0) {
            out.println("<script>alert('Registration successful! Please log in.');location='login.jsp';</script>");
        } else {
            out.println("<script>alert('Registration failed.');history.back();</script>");
        }
    }

} catch (SQLException e) {
    e.printStackTrace();
    out.println("<p style='color:red;'>A database error occurred. Please try again later.</p>");
    out.println("<a href='register.jsp'>Back to register</a>");
}
%>
