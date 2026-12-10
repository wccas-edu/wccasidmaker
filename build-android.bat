@echo off
setlocal
where node >nul 2>nul || (echo Install Node.js 22 or newer first.& pause& exit /b 1)
where java >nul 2>nul || (echo Install Android Studio and its bundled JDK first.& pause& exit /b 1)
if not exist android\gradlew.bat (
  call npm install || exit /b 1
  call npm run build:bridge || exit /b 1
  call npx cap add android || exit /b 1
  node scripts\patch-android.mjs || exit /b 1
)
call npm run build:bridge || exit /b 1
call npx cap sync android || exit /b 1
cd android
call gradlew.bat assembleDebug
if errorlevel 1 exit /b 1
echo.
echo APK created at: android\app\build\outputs\apk\debug\app-debug.apk
pause
