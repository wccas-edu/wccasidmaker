WCCAS ID MAKER 3.0 - ANDROID PACKAGE
===================================

This package wraps the supplied HTML/CSS/JavaScript app using Capacitor 8.
Android compatibility configuration: Android 13, 14, 15 and 16.
Android compile/target SDK: API 36. Minimum SDK: 24 (Android 7.0).

IMPORTANT
---------
A compiled APK is not included because this build environment does not have Android
Studio or the Android SDK/build tools. Use the included Windows build script or the
GitHub Actions workflow to compile the APK.

BUILD ON WINDOWS
----------------
1. Install Node.js 22 or newer.
2. Install Android Studio 2025.2.1 or newer.
3. In Android Studio > SDK Manager, install Android SDK Platform 36 and Build Tools 36.
4. Open this folder in Command Prompt and run build-android.bat.
5. The debug APK will be created at:
   android\app\build\outputs\apk\debug\app-debug.apk
6. Copy app-debug.apk to your Android phone and install it. Allow installation from
   the app used to open the APK if Android asks.

BUILD USING GITHUB ACTIONS
-------------------------
1. Create a GitHub repository and upload all files in this package.
2. Open the repository's Actions tab.
3. Run "Build WCCAS ID Maker APK" using Run workflow.
4. Download the artifact named WCCAS-ID-Maker-Android-APK.
5. Extract app-debug.apk and install it on the Android device.

ANDROID APP BEHAVIOR
--------------------
- HTML, CSS, JavaScript, and school ID templates are bundled locally; internet is not
  required to open or use the core ID maker.
- Android photo capture uses the Android camera/photo picker. After capture/selection,
  the photo is inserted into the existing ID photo area.
- Generated student JPEGs and print-sheet PDF are packaged in ZIP files. The app
  opens Android's share sheet so the user can save the ZIP to Files, Drive, etc.
- The print-sheet PDF is included in the ZIP under PRINT PDF ID ELEMENTARY.

TEST BEFORE DISTRIBUTION
------------------------
Test camera capture, photo upload, signature drawing/upload, ZIP export, PDF export,
print-queue behavior, and screen layout on physical Android 13, 14, 15 and 16 devices.
A debug APK is for testing/sideloading. For Google Play distribution, create a signed
release AAB/APK and complete the Play Console requirements.
