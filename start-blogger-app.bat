@echo off
title Blogger - Blog Publishing Platform
color 0F

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                      Blogger Platform                       ║
echo ║                  Powered by Google                          ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo [1/4] Checking system requirements...
where java >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Java not found. Please install Java 17+
    pause
    exit /b 1
)

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Node.js not found. Please install Node.js
    pause
    exit /b 1
)
echo ✓ System requirements met

echo.
echo [2/4] Cleaning up previous instances...
taskkill /f /im java.exe >nul 2>&1
taskkill /f /im node.exe >nul 2>&1
echo ✓ Previous instances cleaned

echo.
echo [3/4] Starting backend services...
cd springapp
if not exist "target\blogapp-0.0.1-SNAPSHOT.jar" (
    echo Building backend...
    call mvn clean package -DskipTests -q
)

start "Blogger Backend" java -jar target\blogapp-0.0.1-SNAPSHOT.jar
echo ✓ Backend starting on port 8081

echo.
echo [4/4] Starting frontend application...
timeout /t 8 /nobreak >nul

cd ..\reactapp
start "Blogger Frontend" npm run dev
echo ✓ Frontend starting on port 5173

timeout /t 5 /nobreak >nul

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                   🚀 Blogger is Ready!                      ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║                                                              ║
echo ║  Application: http://localhost:5173                         ║
echo ║  API Server:  http://localhost:8081                         ║
echo ║                                                              ║
echo ║  Features:                                                   ║
echo ║  ✓ Clean Blogger-style interface                            ║
echo ║  ✓ User authentication & roles                              ║
echo ║  ✓ Blog creation & management                                ║
echo ║  ✓ Comments & content reporting                             ║
echo ║  ✓ Admin dashboard                                           ║
echo ║  ✓ Responsive design                                         ║
echo ║  ✓ MySQL database integration                                ║
echo ║                                                              ║
echo ║  Test the application:                                       ║
echo ║  1. Register new account at /register                       ║
echo ║  2. Sign in as admin to create posts                        ║
echo ║  3. Sign in as user to read and comment                     ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo Opening Blogger in your browser...
timeout /t 3 /nobreak >nul
start http://localhost:5173

echo.
echo Blogger is now running! Press any key to close this window.
echo (The application will continue running in the background)
pause >nul