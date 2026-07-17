@echo off
set "PT=D:\Software\TabA8-SM-X205-Root-Toolkit\03-Platform-Tools\platform-tools"
set "MAGISK=D:\Software\TabA8-SM-X205-Root-Toolkit\05-Magisk\Magisk-v30.7.zip"
set "PATH=%PT%;%PATH%"
echo Pushing Magisk to /sdcard/ ...
adb devices
adb push "%MAGISK%" /sdcard/Magisk-v30.7.zip
if errorlevel 1 (
  echo FAILED. Is USB debugging authorized and tablet unlocked?
) else (
  echo OK - flash Magisk-v30.7.zip from TWRP Install menu.
)
pause
