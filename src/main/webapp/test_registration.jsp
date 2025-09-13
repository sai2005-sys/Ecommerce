<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ecommerce.util.DBUtil" %>
<%@ page import="com.ecommerce.bean.User" %>
<%@ page import="com.ecommerce.dao.UserDao" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Registration Test Results</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .success { color: green; background: #e8f5e8; padding: 10px; border-radius: 5px; }
        .error { color: red; background: #ffe8e8; padding: 10px; border-radius: 5px; }
        table { border-collapse: collapse; width: 100%; margin: 20px 0; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h1>Registration Test Results</h1>
    
    <%
    try {
        // Test 1: Database Connection
        out.println("<h2>Test 1: Database Connection</h2>");
        Connection conn = DBUtil.getConnection();
        out.println("<div class='success'>✓ Database connection successful!</div>");
        
        // Test 2: Registration
        out.println("<h2>Test 2: User Registration</h2>");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        
        if (name != null && email != null && password != null) {
            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPassword_hash(password);
            user.setPhone(phone);
            
            UserDao userDao = new UserDao();
            boolean success = userDao.registerUser(user);
            
            if (success) {
                out.println("<div class='success'>✓ User registration successful!</div>");
            } else {
                out.println("<div class='error'>✗ User registration failed!</div>");
            }
        } else {
            out.println("<div class='error'>✗ Missing form parameters</div>");
        }
        
        // Test 3: Show all users
        out.println("<h2>Test 3: All Users in Database</h2>");
        Statement stmt = conn.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM users ORDER BY id DESC");
        
        out.println("<table>");
        out.println("<tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Created</th></tr>");
        
        int userCount = 0;
        while (rs.next()) {
            userCount++;
            out.println("<tr>");
            out.println("<td>" + rs.getInt("id") + "</td>");
            out.println("<td>" + rs.getString("name") + "</td>");
            out.println("<td>" + rs.getString("email") + "</td>");
            out.println("<td>" + (rs.getString("phone") != null ? rs.getString("phone") : "N/A") + "</td>");
            out.println("<td>" + rs.getTimestamp("created_at") + "</td>");
            out.println("</tr>");
        }
        out.println("</table>");
        
        if (userCount == 0) {
            out.println("<div class='error'>✗ No users found in database!</div>");
        } else {
            out.println("<div class='success'>✓ Found " + userCount + " users in database</div>");
        }
        
        conn.close();
        
    } catch (Exception e) {
        out.println("<div class='error'>✗ Error: " + e.getMessage() + "</div>");
        out.println("<pre>");
        e.printStackTrace(new java.io.PrintWriter(out));
        out.println("</pre>");
    }
    %>
    
    <br><br>
    <a href="test_registration.html">← Test Again</a> | 
    <a href="index.html">← Back to Home</a>
</body>
</html>
