<%@ page import="java.sql.*" %>
<%@ page import="util.DBUtil" %>
<%@ page import="util.HtmlUtil" %>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
request.setCharacterEncoding("UTF-8");

String username = request.getParameter("username");
String password = request.getParameter("password");

if (username == null || username.trim().isEmpty()
        || password == null || password.isEmpty()) {
    out.println("<script>alert('Username and password are required.');location='login.jsp';</script>");
    return;
}

String sql = "SELECT chinese_name FROM users WHERE username=? AND password=?";
try (Connection conn = DBUtil.getConnection();
     PreparedStatement ps = conn.prepareStatement(sql)) {

    ps.setString(1, username);
    ps.setString(2, password);

    try (ResultSet rs = ps.executeQuery()) {
        if (rs.next()) {
            session.setAttribute("username", username);
            session.setAttribute("chinese_name", rs.getString("chinese_name"));
            response.sendRedirect("success.jsp");
            return;
        }
    }
    out.println("<script>alert('Login failed. Check your credentials.');location='login.jsp';</script>");

} catch (SQLException e) {
    // Log full detail server-side; show a generic message to the user.
    e.printStackTrace();
    out.println("<p style='color:red;'>A database error occurred. Please try again later.</p>");
    out.println("<a href='login.jsp'>Back to login</a>");
}
%>
