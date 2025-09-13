# E-Commerce Application Setup Instructions

## Prerequisites
1. **Java 17 or higher** - Already installed ✓
2. **MySQL Server** - Running on localhost:3306
3. **Apache Tomcat** (optional, for easier deployment)

## Database Setup

### Step 1: Connect to MySQL
Open MySQL command line or MySQL Workbench and connect with:
- Host: 127.0.0.1
- Port: 3306
- Username: root
- Password: sumit

### Step 2: Create Database and Tables
Run the SQL script provided:
```bash
mysql -u root -p < setup_database.sql
```

Or copy and paste the contents of `setup_database.sql` into your MySQL client.

### Step 3: Verify Database Setup
Check that tables were created:
```sql
USE ecommerce;
SHOW TABLES;
SELECT * FROM products;
```

## Running the Application

### Option 1: Using the Batch Script (Windows)
1. Double-click `run_app.bat`
2. The script will automatically:
   - Check for Java installation
   - Look for Tomcat installation
   - Deploy the WAR file
   - Start the application

### Option 2: Manual Tomcat Deployment
1. Install Apache Tomcat
2. Copy `target\ECommerceAppMaven-1.0-SNAPSHOT.war` to Tomcat's `webapps` directory
3. Start Tomcat
4. Access the application at: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/`

### Option 3: Using an IDE
1. Open the project in NetBeans, Eclipse, or IntelliJ IDEA
2. Configure the database connection
3. Run the project directly from the IDE

## Application Features

### Available Pages:
- **Home**: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/`
- **Login**: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/login.jsp`
- **Register**: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/register.jsp`
- **Products**: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/products`
- **Cart**: `http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/cart`

### Sample Data:
The application comes with sample products in different categories:
- Electronics (Laptop, Smartphone)
- Clothing (T-Shirt, Jeans)
- Books (Programming Book)
- Home & Garden (Garden Tools)

## Troubleshooting

### Database Connection Issues:
- Ensure MySQL is running on port 3306
- Verify username is 'root' and password is 'sumit'
- Check that the database 'ecommerce' exists

### Application Not Starting:
- Verify Java 17+ is installed
- Check that the WAR file exists in the target directory
- Ensure no other application is using port 8080

### Compilation Issues:
If you need to recompile the project:
```bash
javac -cp "target\ECommerceAppMaven-1.0-SNAPSHOT\WEB-INF\lib\*" -d target\classes src\main\java\com\ecommerce\util\DBUtil.java src\main\java\com\ecommerce\bean\*.java src\main\java\com\ecommerce\dao\*.java src\main\java\com\ecommerce\controller\*.java
```

## Project Structure
```
src/main/java/com/ecommerce/
├── bean/          # Data models (User, Product, Cart, etc.)
├── controller/    # Servlets (Login, Register, Product, etc.)
├── dao/          # Data Access Objects
└── util/         # Database utilities

src/main/webapp/
├── *.jsp         # JSP pages
├── *.html        # HTML pages
└── META-INF/     # Configuration files
```

## Database Schema
The application uses the following main tables:
- `users` - User accounts
- `products` - Product catalog
- `categories` - Product categories
- `carts` - Shopping carts
- `cart_items` - Items in carts
- `orders` - Order information
- `order_items` - Items in orders
- `addresses` - User addresses
- `payments` - Payment information

## Next Steps
1. Set up the database using the provided SQL script
2. Run the application using one of the methods above
3. Test the registration and login functionality
4. Browse products and test the shopping cart
5. Customize the application as needed

For any issues, check the console output for error messages and ensure all prerequisites are met.
