@echo off
echo ========================================
echo        Starting InkFlow Blog App
echo ========================================

echo.
echo Checking MySQL service...
net start mysql 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo MySQL service not found. Please ensure MySQL is installed and running.
    echo You can install MySQL from: https://dev.mysql.com/downloads/mysql/
    echo.
    echo Alternatively, the app will try to connect to MySQL on localhost:3306
    echo with username: root, password: root
    echo.
)

echo.
echo Building and starting backend...
cd springapp
start "InkFlow Backend" cmd /k "mvn clean package -DskipTests && java -jar target\blogapp-0.0.1-SNAPSHOT.jar"

echo.
echo Waiting for backend to start...
timeout /t 10 /nobreak >nul

echo.
echo Starting frontend...
cd ..\reactapp
start "InkFlow Frontend" cmd /k "npm install && npm run dev"

echo.
echo ========================================
echo InkFlow is starting up!
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:5173
echo.
echo Login credentials:
echo - Admin (Writer): admin / adminpass
echo - User (Reader): user / password
echo ========================================

pause