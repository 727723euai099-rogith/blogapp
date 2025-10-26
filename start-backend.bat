@echo off
echo Starting InkFlow Backend...

cd springapp

echo Building application...
call mvn clean package -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    pause
    exit /b 1
)

echo Starting Spring Boot application...
java -jar target\blogapp-0.0.1-SNAPSHOT.jar

pause