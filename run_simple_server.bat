@echo off
echo ========================================
echo    E-Commerce Application Server
echo ========================================
echo.

REM Check if Java is available
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    pause
    exit /b 1
)

echo Java is available ✓
echo.

REM Set up database first
echo Setting up database...
echo Please make sure MySQL is running on localhost:3306
echo Username: root, Password: sumit
echo.

REM Run database setup
mysql -u root -p -e "source setup_database.sql" 2>nul
if %errorlevel% neq 0 (
    echo WARNING: Database setup failed or already exists
    echo Please manually run setup_database.sql in MySQL
    echo.
)

echo.
echo Starting simple HTTP server...
echo.

REM Create a simple web server using Python if available
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo Using Python HTTP server...
    echo.
    echo Application will be available at:
    echo http://localhost:8000
    echo.
    echo Press Ctrl+C to stop the server
    echo.
    python -m http.server 8000 --directory target\ECommerceAppMaven-1.0-SNAPSHOT
) else (
    echo Python not found. Trying alternative...
    echo.
    echo Please open your browser and go to:
    echo file:///%CD%\target\ECommerceAppMaven-1.0-SNAPSHOT\index.html
    echo.
    echo Or use any web server to serve the files from:
    echo %CD%\target\ECommerceAppMaven-1.0-SNAPSHOT\
    echo.
    pause
)

