@echo off
setlocal
cd /d "%~dp0"

echo Building Win64 solution...
devtools\bin\vpc.exe /2026 /win64 /dp /portal2 /nop4add /nocheckfiles /NO_CEG +socketlib +serverbrowser +game +sfm /mksln portal2_win64.slnx
pause
