@echo off
echo Starting InkFlow with fixed authentication...

cd springapp
echo Building backend...
call mvn clean package -DskipTests -q

echo Starting backend...
start "Backend" java -jar target\blogapp-0.0.1-SNAPSHOT.jar

echo Waiting for backend to start...
timeout /t 8 /nobreak >nul

cd ..\reactapp
echo Starting frontend...
start "Frontend" npm run dev

echo.
echo ========================================
echo InkFlow is starting!
echo.
echo Backend: http://localhost:8081
echo Frontend: http://localhost:5173
echo.
echo 1. Register at /register
echo 2. Login with your registered credentials
echo ========================================