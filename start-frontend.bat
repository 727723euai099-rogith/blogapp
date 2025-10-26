@echo off
echo Starting InkFlow Frontend...

cd reactapp

echo Installing dependencies...
call npm install

echo Starting React development server...
call npm run dev

pause