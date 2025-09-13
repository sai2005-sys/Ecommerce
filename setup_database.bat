@echo off
echo ========================================
echo    Database Setup Script
echo ========================================
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL command line client not found
    echo Please install MySQL or add it to your PATH
    echo.
    echo You can also manually run the setup_database.sql file
    echo in MySQL Workbench or any MySQL client
    pause
    exit /b 1
)

echo MySQL client found ✓
echo.

echo Setting up database...
echo.
echo This will:
echo 1. Create the 'ecommerce' database
echo 2. Create all required tables
echo 3. Insert sample data
echo.

echo Please enter your MySQL root password when prompted...
echo.

REM Run the SQL script
mysql -u root -p < setup_database.sql

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Database setup failed
    echo Please check your MySQL connection and try again
    echo.
    echo You can also manually run the setup_database.sql file
    echo in MySQL Workbench or any MySQL client
    pause
    exit /b 1
)

echo.
echo ========================================
echo    Database Setup Complete! ✓
echo ========================================
echo.
echo Database 'ecommerce' created with all tables and sample data
echo.
echo You can now run the application using start_application.bat
echo.
pause
