@echo off
echo Starting Tomcat Server...

REM Set environment variables
set JAVA_HOME=C:\Program Files\Java\jdk-24
set CATALINA_HOME=C:\Program Files\Apache Software Foundation\Tomcat 8.5
set PATH=%JAVA_HOME%\bin;%PATH%

echo JAVA_HOME: %JAVA_HOME%
echo CATALINA_HOME: %CATALINA_HOME%
echo.

REM Copy WAR file
echo Copying WAR file...
copy "target\ECommerceAppMaven-1.0-SNAPSHOT.war" "%CATALINA_HOME%\webapps\" >nul
echo WAR file copied.

REM Start Tomcat
echo Starting Tomcat...
cd /d "%CATALINA_HOME%\bin"
startup.bat

echo.
echo Tomcat is starting...
echo Please wait 10-15 seconds for the application to be ready.
echo.
echo Then open your browser and go to:
echo http://localhost:8080/ECommerceAppMaven-1.0-SNAPSHOT/
echo.
pause

