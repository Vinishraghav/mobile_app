@echo off
echo 📱 StudyHub Device Launcher
echo =========================
echo.

cd C:\Users\vinis\Downloads\studyhub_mobile

echo 🔍 Checking connected devices...
flutter devices
echo.

if %ERRORLEVEL% NEQ 0 (
    echo ❌ Error checking devices. Make sure:
    echo   - Flutter is installed and in PATH
    echo   - Phone is connected via USB
    echo   - USB Debugging is enabled on phone
    echo.
    echo 🔧 Try these fixes:
    echo   1. Reconnect USB cable
    echo   2. Enable Developer Options: Settings ^> About ^> Build number (tap 7x)
    echo   3. Enable USB Debugging: Settings ^> Developer options ^> USB debugging
    echo   4. Run: adb kill-server ^&^& adb start-server
    echo.
    pause
    exit /b 1
)

echo ✅ Device check complete
echo.

set /p choice="🚀 Launch StudyHub on device? (Y/N): "
if /i "%choice%"=="Y" (
    echo 📱 Starting app on Motorola device...
    flutter run -d ZA222L65T2
) else (
    echo 👋 Launch cancelled
)

echo.
echo 💡 Quick tip: Always use 'flutter run -d ZA222L65T2' to ensure device launch
pause
