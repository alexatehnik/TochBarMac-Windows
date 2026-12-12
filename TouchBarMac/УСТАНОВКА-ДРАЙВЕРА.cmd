@echo off
chcp 65001 >nul
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo  ОШИБКА: запустите этот файл ПРАВЫМ кликом -^> "Запуск от имени администратора".
  echo.
  pause
  exit /b 1
)

echo [1/3] Включаю test mode...
bcdedit /set testsigning on
if %errorlevel% neq 0 echo   bcdedit вернул ошибку %errorlevel%

echo [2/3] Устанавливаю драйвер DFRDisplayKm (iBridge Display)...
pnputil /add-driver "%~dp0..\DFRDisplayKm\DFRDisplayKm.inf" /install
if %errorlevel% neq 0 echo   pnputil вернул ошибку %errorlevel%

echo [3/3] Готово.
echo.
echo  ВАЖНО: перезагрузите компьютер.
echo  После перезагрузки запустите TouchBarMac.exe
echo  (проверка: TouchBarMac.exe --selftest , результат в selftest.log).
echo.
pause
