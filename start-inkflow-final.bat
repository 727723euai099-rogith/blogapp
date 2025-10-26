@echo off
title InkFlow - Professional Blog Platform
color 0A

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                        InkFlow v1.0                         ║
echo ║              Professional Blog Platform                      ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo [1/5] Checking prerequisites...
where java >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Java not found. Please install Java 17 or higher.
    pause
    exit /b 1
)

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ Node.js not found. Please install Node.js.
    pause
    exit /b 1
)

echo ✓ Java and Node.js found

echo.
echo [2/5] Stopping any running instances...
taskkill /f /im java.exe >nul 2>&1
taskkill /f /im node.exe >nul 2>&1
echo ✓ Cleaned up previous instances

echo.
echo [3/5] Starting MySQL backend...
cd springapp
if not exist "target\blogapp-0.0.1-SNAPSHOT.jar" (
    echo Building backend...
    call mvn clean package -DskipTests -q
    if %errorlevel% neq 0 (
        echo ✗ Backend build failed
        pause
        exit /b 1
    )
)

start "InkFlow Backend" java -jar target\blogapp-0.0.1-SNAPSHOT.jar
echo ✓ Backend starting on port 8081...

echo.
echo [4/5] Waiting for backend initialization...
timeout /t 12 /nobreak >nul

echo Testing backend connection...
for /l %%i in (1,1,5) do (
    curl -s http://localhost:8081/api/blogs?page=0&size=1 >nul 2>&1
    if !errorlevel! equ 0 (
        echo ✓ Backend is ready
        goto backend_ready
    )
    echo Waiting... (attempt %%i/5)
    timeout /t 3 /nobreak >nul
)

echo ✗ Backend failed to start properly
pause
exit /b 1

:backend_ready
echo.
echo [5/5] Starting React frontend...
cd ..\reactapp
start "InkFlow Frontend" npm run dev
echo ✓ Frontend starting on port 5173...

timeout /t 5 /nobreak >nul

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║                    🚀 InkFlow is Ready!                     ║
echo ╠══════════════════════════════════════════════════════════════╣
echo ║  Frontend: http://localhost:5173                            ║
echo ║  Backend:  http://localhost:8081                            ║
echo ║                                                              ║
echo ║  Features:                                                   ║
echo ║  ✓ User Registration & Authentication                        ║
echo ║  ✓ Admin & Reader Roles                                      ║
echo ║  ✓ Blog Creation & Management                                ║
echo ║  ✓ Comments & Reporting System                               ║
echo ║  ✓ Admin Dashboard                                           ║
echo ║  ✓ Professional Black & White Theme                         ║
echo ║  ✓ MySQL Database Integration                                ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

echo Opening InkFlow in your default browser...
timeout /t 2 /nobreak >nul
start http://localhost:5173

echo.
echo InkFlow is now running! Press any key to exit this window.
echo (The application will continue running in the background)
pause >nul