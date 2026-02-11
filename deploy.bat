@echo off
echo ========================================
echo  FoodExpress - Complete Deployment
echo ========================================
echo.

REM Check if MySQL is running
echo [1/5] Checking MySQL Server...
sc query MySQL80 | find "RUNNING" >nul
if errorlevel 1 (
    echo    ❌ MySQL is not running. Starting...
    net start MySQL80
    timeout /t 3 >nul
) else (
    echo    ✅ MySQL is running
)
echo.

REM Setup database
echo [2/5] Setting up database...
echo    This will create the 'foodexpress' database with sample data.
echo    Database: foodexpress
echo    Username: root
echo    Password: Gowda@789
echo.
set /p setup="    Run database setup? (y/n): "
if /i "%setup%"=="y" (
    mysql -u root -pGowda@789 < "database\schema.sql"
    if errorlevel 1 (
        echo    ❌ Database setup failed!
        echo    Please check:
        echo      - MySQL is installed
        echo      - Password is correct: Gowda@789
     echo      - MySQL is accessible on port 3306
        pause
        exit /b 1
    ) else (
        echo    ✅ Database setup complete!
    )
)
echo.

REM Check if Maven is installed
echo [3/5] Checking Maven...
where mvn >nul 2>&1
if errorlevel 1 (
    echo    ❌ Maven not found!
    echo    Please install Maven from: https://maven.apache.org/download.cgi
    echo.
    echo    Skipping build...
    echo.
) else (
    echo    ✅ Maven found
    echo.
    
    REM Build project
    echo [4/5] Building project with Maven...
    call mvn clean package
    if errorlevel 1 (
        echo    ❌ Build failed!
        pause
        exit /b 1
    ) else (
        echo    ✅ Build successful!
    )
)
echo.

REM Check for Tomcat
echo [5/5] Checking Tomcat...
if defined CATALINA_HOME (
    echo    ✅ Tomcat found at: %CATALINA_HOME%
    echo.
    
    set /p deploy="    Deploy to Tomcat? (y/n): "
    if /i "%deploy%"=="y" (
        if exist "target\food-delivery.war" (
            echo    Deploying WAR file...
            copy /Y "target\food-delivery.war" "%CATALINA_HOME%\webapps\" >nul
            echo    ✅ Deployed successfully!
            echo.
            echo    Starting Tomcat...
            call "%CATALINA_HOME%\bin\startup.bat"
            timeout /t 5 >nul
            echo.
            echo    ✅ Application deployed!
            echo    Access at: http://localhost:8080/food-delivery/
            echo.
            set /p open="    Open in browser? (y/n): "
            if /i "%open%"=="y" (
                start http://localhost:8080/food-delivery/
            )
        ) else (
            echo    ❌ WAR file not found. Please build first.
        )
    )
) else (
    echo    ⚠️  Tomcat not found (CATALINA_HOME not set)
    echo    Please install Apache Tomcat from: https://tomcat.apache.org/
    echo.
    echo    Alternative: Open webapp/index.jsp directly in browser
    echo    (Note: Some backend features require Tomcat)
    echo.
    set /p openDirect="    Open static version? (y/n): "
    if /i "%openDirect%"=="y" (
        start "" "webapp\index.jsp"
    )
)

echo.
echo ========================================
echo Deployment Complete!
echo ========================================
echo.
echo Credentials for testing:
echo  - Admin: admin@foodexpress.com / admin123
echo  - User:  john@example.com / password123
echo.
pause
