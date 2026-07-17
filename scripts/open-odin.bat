@echo off
set "ODIN=D:\Software\TabA8-SM-X205-Root-Toolkit\02-Odin\Odin3_v3.14.4\Odin3_v3.14.4.exe"
echo Launching Odin as administrator...
echo Remember: Options -^> uncheck Auto Reboot when flashing TWRP.
powershell -Command "Start-Process -FilePath '%ODIN%' -Verb RunAs"
