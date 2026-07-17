@echo off
setlocal
set "PT=D:\Software\TabA8-SM-X205-Root-Toolkit\03-Platform-Tools\platform-tools"
set "PATH=%PT%;%PATH%"
echo === Platform tools ===
adb version
fastboot --version
echo.
echo === adb devices ===
adb devices -l
echo.
echo === fastboot devices ===
fastboot devices
echo.
echo If tablet is blank here: enable USB debugging, accept RSA prompt, reinstall Samsung USB driver.
pause
