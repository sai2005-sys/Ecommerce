<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.ecommerce.util.DBUtil" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Database Test</title>
</head>
<body>
    <h1>Database Connection Test</h1>
    
    <%
    try {
        // Test database connection
        Connection conn = DBUtil.getConnection();
        out.println("<p style='color: green;'>✓ Database connection successful!</p>");
        
        // Test creating a user
        String sql = "INSERT INTO users (name, email, password_hash, phone) VALUES (?, ?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, "Test User");
        stmt.setString(2, "test@example.com");
        stmt.setString(3, "hashed_password");
        stmt.setString(4, "1234567890");
        
        int rowsInserted = stmt.executeUpdate();
        out.println("<p style='color: green;'>✓ User inserted successfully! Rows affected: " + rowsInserted + "</p>");
        
        // Test selecting users
        Statement selectStmt = conn.createStatement();
        ResultSet rs = selectStmt.executeQuery("SELECT * FROM users");
        out.println("<h2>Users in database:</h2>");
        out.println("<table border='1'>");
        out.println("<tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th></tr>");
        
        while (rs.next()) {
            out.println("<tr>");
            out.println("<td>" + rs.getInt("id") + "</td>");
            out.println("<td>" + rs.getString("name") + "</td>");
            out.println("<td>" + rs.getString("email") + "</td>");
            out.println("<td>" + rs.getString("phone") + "</td>");
            out.println("</tr>");
        }
        out.println("</table>");
        
        conn.close();
        out.println("<p style='color: green;'>✓ Test completed successfully!</p>");
        
    } catch (Exception e) {
        out.println("<p style='color: red;'>✗ Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
    %>
    
    <br><br>
    <a href="index.html">← Back to Home</a>
</body>
</html>
