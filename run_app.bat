@echo off
echo Starting E-Commerce Application...
echo.
echo Please make sure MySQL is running on localhost:3306
echo Database: root
echo Password: sumit
echo.
echo The application will be available at: http://localhost:8080
echo.
echo Press Ctrl+C to stop the application
echo.

REM Check if Java is available
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Java is not installed or not in PATH
    pause
    exit /b 1
)

REM Check if the WAR file exists
if not exist "target\ECommerceAppMaven-1.0-SNAPSHOT.war" (
    echo Error: WAR file not found. Please compile the project first.
    pause
    exit /b 1
)

echo Starting application...
echo.

REM Try to find and use Tomcat if available
set TOMCAT_HOME=
for /d %%i in ("C:\Program Files\Apache Software Foundation\Tomcat*") do set TOMCAT_HOME=%%i
for /d %%i in ("C:\Program Files (x86)\Apache Software Foundation\Tomcat*") do set TOMCAT_HOME=%%i
for /d %%i in ("C:\apache-tomcat*") do set TOMCAT_HOME=%%i

if defined TOMCAT_HOME (
    echo Found Tomcat at: %TOMCAT_HOME%
    echo Copying WAR file to webapps directory...
    copy "target\ECommerceAppMaven-1.0-SNAPSHOT.war" "%TOMCAT_HOME%\webapps\"
    echo.
    echo Starting Tomcat...
    "%TOMCAT_HOME%\bin\startup.bat"
    echo.
    echo Application started! Please open your browser and go to:
    echo http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/
    echo.
    echo Press any key to stop Tomcat...
    pause >nul
    "%TOMCAT_HOME%\bin\shutdown.bat"
) else (
    echo Tomcat not found. Please install Apache Tomcat or use an IDE like NetBeans/Eclipse to run the application.
    echo.
    echo Alternative: You can manually deploy the WAR file to any servlet container.
    echo WAR file location: target\ECommerceAppMaven-1.0-SNAPSHOT.war
    echo.
    pause
)
