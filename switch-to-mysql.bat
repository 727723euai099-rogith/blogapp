@echo off
echo Switching InkFlow to MySQL Database...

echo.
echo 1. Stopping existing backend...
taskkill /F /IM java.exe 2>nul

echo.
echo 2. Building application...
cd springapp
call mvn clean package -DskipTests

echo.
echo 3. Starting with MySQL...
java -jar target\blogapp-0.0.1-SNAPSHOT.jar

pause