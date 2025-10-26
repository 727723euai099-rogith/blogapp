@echo off
echo Starting InkFlow Blog Application...
echo.

echo Starting Spring Boot Backend...
start "Backend" cmd /k "cd springapp && mvn spring-boot:run"

echo Waiting for backend to start...
timeout /t 10 /nobreak > nul

echo Starting React Frontend...
start "Frontend" cmd /k "cd reactapp && npm run dev"

echo.
echo Both services are starting...
echo Backend will be available at: http://localhost:8080
echo Frontend will be available at: http://localhost:5173
echo.
echo Press any key to exit...
pause > nul