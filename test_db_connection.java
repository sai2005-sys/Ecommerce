import java.sql.Connection;
import java.sql.Statement;
import java.sql.ResultSet;

public class test_db_connection {
    public static void main(String[] args) {
        try {
            // Test database connection
            com.ecommerce.util.DBUtil dbUtil = new com.ecommerce.util.DBUtil();
            Connection conn = dbUtil.getConnection();
            System.out.println("Database connection successful!");
            
            // Test inserting a user
            String sql = "INSERT INTO users (name, email, password_hash, phone) VALUES (?, ?, ?, ?)";
            java.sql.PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, "Test User");
            stmt.setString(2, "test@example.com");
            stmt.setString(3, "hashed_password");
            stmt.setString(4, "1234567890");
            
            int rowsInserted = stmt.executeUpdate();
            System.out.println("Rows inserted: " + rowsInserted);
            
            // Test selecting users
            Statement selectStmt = conn.createStatement();
            ResultSet rs = selectStmt.executeQuery("SELECT * FROM users");
            System.out.println("Users in database:");
            while (rs.next()) {
                System.out.println("ID: " + rs.getInt("id") + ", Name: " + rs.getString("name") + ", Email: " + rs.getString("email"));
            }
            
            conn.close();
            System.out.println("Test completed successfully!");
            
        } catch (Exception e) {
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
