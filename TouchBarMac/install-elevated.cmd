@echo off
chcp 65001 >nul
set LOG=%~dp0install.log
echo === TouchBarMac driver install %date% %time% === > "%LOG%"

echo [1/3] bcdedit /set testsigning on >> "%LOG%"
bcdedit /set testsigning on >> "%LOG%" 2>&1
echo exit=%errorlevel% >> "%LOG%"

echo [2/3] pnputil /add-driver >> "%LOG%"
pnputil /add-driver "%~dp0..\DFRDisplayKm\DFRDisplayKm.inf" /install >> "%LOG%" 2>&1
echo exit=%errorlevel% >> "%LOG%"

echo [3/3] done >> "%LOG%"
bcdedit /enum {current} >> "%LOG%" 2>&1
exit /b 0
