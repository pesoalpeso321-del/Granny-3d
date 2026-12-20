@echo off
chcp 65001 >nul
echo === Granny 3D: بناء ملف exe ===
where node >nul 2>nul || (echo ثبّت Node.js اولا من https://nodejs.org ثم اعد التشغيل & pause & exit /b 1)
call npm install || (echo فشل التثبيت - تاكد من الانترنت & pause & exit /b 1)
call npm run dist || (echo فشل البناء & pause & exit /b 1)
echo.
echo تم! ستجد الملفات داخل المجلد dist :
dir /b dist\*.exe
pause
