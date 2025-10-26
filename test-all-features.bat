@echo off
echo ========================================
echo InkFlow Complete Feature Test
echo ========================================
echo.

echo 1. Starting backend...
cd springapp
start "Backend" java -jar target\blogapp-0.0.1-SNAPSHOT.jar
echo Backend starting on port 8081...

echo.
echo 2. Waiting for backend to initialize...
timeout /t 10 /nobreak >nul

echo.
echo 3. Testing backend health...
curl -s http://localhost:8081/api/blogs?page=0&size=1 >nul
if %errorlevel% equ 0 (
    echo ✓ Backend is running
) else (
    echo ✗ Backend not responding
    goto :error
)

echo.
echo 4. Starting frontend...
cd ..\reactapp
start "Frontend" npm run dev
echo Frontend starting on port 5173...

echo.
echo 5. Waiting for frontend to start...
timeout /t 8 /nobreak >nul

echo.
echo ========================================
echo InkFlow is ready for testing!
echo ========================================
echo.
echo Backend: http://localhost:8081
echo Frontend: http://localhost:5173
echo.
echo TEST CHECKLIST:
echo ================
echo □ 1. Register new admin user at /register
echo □ 2. Register new regular user at /register  
echo □ 3. Login as admin at /admin-login
echo □ 4. Create a blog post at /create
echo □ 5. View blog post and add comments
echo □ 6. Report a blog post
echo □ 7. Check admin dashboard at /dashboard
echo □ 8. Login as regular user at /user-login
echo □ 9. Read posts and add comments
echo □ 10. Test logout functionality
echo.
echo Press any key to open the app in browser...
pause >nul
start http://localhost:5173
goto :end

:error
echo.
echo ========================================
echo ERROR: Failed to start the application
echo ========================================
echo Please check:
echo - MySQL is running on port 3306
echo - Database 'blogdb' exists
echo - Backend jar file exists in springapp/target/
echo.

:end
echo.
echo Test completed. Check the browser for full functionality testing.