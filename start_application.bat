@echo off
echo ========================================
echo    E-Commerce Application Launcher
echo ========================================
echo.

REM Check if Java is available
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Java is not installed or not in PATH
    echo Please install Java 17 or higher
    pause
    exit /b 1
)

echo Java is available ✓
echo.

REM Check if WAR file exists
if not exist "target\ECommerceAppMaven-1.0-SNAPSHOT.war" (
    echo ERROR: WAR file not found
    echo Please compile the project first
    pause
    exit /b 1
)

echo WAR file found ✓
echo.

REM Set Tomcat home
set TOMCAT_HOME=C:\Program Files\Apache Software Foundation\Tomcat 8.5

REM Check if Tomcat exists
if not exist "%TOMCAT_HOME%" (
    echo ERROR: Tomcat not found at %TOMCAT_HOME%
    echo Please install Apache Tomcat 8.5 or higher
    pause
    exit /b 1
)

echo Tomcat found at: %TOMCAT_HOME% ✓
echo.

REM Copy WAR file to webapps
echo Copying WAR file to Tomcat webapps directory...
copy "target\ECommerceAppMaven-1.0-SNAPSHOT.war" "%TOMCAT_HOME%\webapps\" >nul
if %errorlevel% neq 0 (
    echo ERROR: Failed to copy WAR file
    echo Please run as Administrator or check permissions
    pause
    exit /b 1
)

echo WAR file copied successfully ✓
echo.

REM Set CATALINA_HOME
set CATALINA_HOME=%TOMCAT_HOME%

REM Start Tomcat
echo Starting Tomcat server...
echo.
start "Tomcat Server" /D "%TOMCAT_HOME%\bin" startup.bat

echo.
echo ========================================
echo    Application Starting...
echo ========================================
echo.
echo Please wait 10-15 seconds for Tomcat to start...
echo.
echo Once started, open your browser and go to:
echo.
echo    http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/
echo.
echo Available pages:
echo    - Home: http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/
echo    - Login: http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/login.jsp
echo    - Register: http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/register.jsp
echo    - Products: http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/products
echo    - Cart: http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/cart
echo.
echo IMPORTANT: Make sure MySQL is running on localhost:3306
echo Database: ecommerce
echo Username: root
echo Password: sumit
echo.
echo Press any key to open the application in your browser...
pause >nul

REM Open browser
start http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/

echo.
echo To stop the application, close the Tomcat window or run:
echo    %TOMCAT_HOME%\bin\shutdown.bat
echo.
pause
