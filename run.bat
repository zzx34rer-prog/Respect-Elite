@echo off
chcp 65001 > nul
title Respect Elite CFW - تشغيل موقع سيرفر ريسبكت اليت
echo ========================================================
echo   🌟 جارٍ تشغيل موقع سيرفر Respect Elite CFW بالكامل... 🌟
echo ========================================================
echo.

where node >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [✓] تم العثور على Node.js
    echo [✓] بدء تشغيل الخادم المحلي على المنفذ 3000...
    start "" http://localhost:3000
    node server.js
) else (
    echo [!] Node.js غير مثبت، جارٍ فتح الموقع مباشرة في المتصفح...
    start "" index.html
)

pause
