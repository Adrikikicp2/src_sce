@echo off
setlocal
cd /d "%~dp0"

echo Building Win64 solution...
devtools\bin\vpc.exe /2026 /win64 /dp /portal2 /nop4add /NO_CEG +python2.5 /nocheckfiles +dmxeditlib +datamodel +dmeutils +materialobjects +mdlobjects +movieobjects +sfmobjects /mksln portal2_swig_win64.slnx
pause
