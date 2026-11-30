@echo off
REM ===== Tonghaki APK build: double-click once after the domain is fixed =====
set DOMAIN=your-domain.ngrok-free.dev

cd /d %~dp0
if "%DOMAIN%"=="your-domain.ngrok-free.dev" (
  echo [ERROR] Open build_apk.bat and set DOMAIN first.
  pause
  exit /b
)
call flutter clean
call flutter pub get
call flutter build apk --release --dart-define=API_BASE_URL=https://%DOMAIN%
echo.
echo APK: %~dp0build\app\outputs\flutter-apk\app-release.apk
explorer "%~dp0build\app\outputs\flutter-apk"
pause
