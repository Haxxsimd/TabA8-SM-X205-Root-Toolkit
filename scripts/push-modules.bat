@echo off
setlocal
set "PT=D:\Software\TabA8-SM-X205-Root-Toolkit\03-Platform-Tools\platform-tools"
set "MOD=D:\Software\TabA8-SM-X205-Root-Toolkit\08-Magisk-Modules"
set "PATH=%PT%;%PATH%"

echo === Devices ===
adb devices
echo.
echo Creating /sdcard/Download/MagiskModules on tablet...
adb shell mkdir -p /sdcard/Download/MagiskModules
if errorlevel 1 (
  echo FAILED - enable USB debugging and authorize PC.
  pause
  exit /b 1
)

echo Pushing modules...
adb push "%MOD%\Shamiko-v1.2.5-414-release.zip" /sdcard/Download/MagiskModules/
adb push "%MOD%\PlayIntegrityFork-v17.zip" /sdcard/Download/MagiskModules/
adb push "%MOD%\ALTERNATE-PlayIntegrityFix_v4.7-inject-s.zip" /sdcard/Download/MagiskModules/

echo.
echo Done. On the tablet:
echo   1. Magisk -^> Settings -^> Zygisk ON, Enforce DenyList ON
echo   2. Magisk -^> Modules -^> Install from storage
echo   3. Flash Shamiko first, reboot
echo   4. Flash PlayIntegrityFork-v17, reboot
echo   5. Do NOT install both PIFork and ALTERNATE PIF together
echo.
pause
