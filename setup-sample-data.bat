@echo off
echo Setting up InkFlow with sample data...
echo.

echo 1. Starting backend (if not already running)...
start /B cmd /c "cd springapp && mvnw.cmd spring-boot:run > ../logs/backend.log 2>&1"

echo 2. Waiting for backend to start...
timeout /t 10 /nobreak > nul

echo 3. Creating default users and sample blog posts...
echo Please open populate-data.html in your browser and click the button to create sample data.
echo.
echo 4. Starting frontend...
start /B cmd /c "cd reactapp && npm run dev > ../logs/frontend.log 2>&1"

echo.
echo Setup complete! 
echo - Backend: http://localhost:8081
echo - Frontend: http://localhost:5173
echo - Sample data: Open populate-data.html in browser
echo.
echo Default login credentials:
echo Admin: admin / adminpass
echo User: user / password
echo.
pause