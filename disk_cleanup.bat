@echo off
echo ==============================
echo   Full System & Network Report
echo ==============================
echo.

set REPORT=%USERPROFILE%\Desktop\System_Report.txt

echo Generating system report...
echo System Report - %DATE% %TIME% > "%REPORT%"
echo ============================= >> "%REPORT%"

echo. >> "%REPORT%"
echo --- System Info --- >> "%REPORT%"
systeminfo >> "%REPORT%"

echo. >> "%REPORT%"
echo --- IP Configuration --- >> "%REPORT%"
ipconfig /all >> "%REPORT%"

echo. >> "%REPORT%"
echo --- Network Connections --- >> "%REPORT%"
netstat -an >> "%REPORT%"

echo. >> "%REPORT%"
echo --- Running Processes --- >> "%REPORT%"
tasklist >> "%REPORT%"

echo.
echo Report saved to Desktop as System_Report.txt
pause
