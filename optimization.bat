@echo off
chcp 65001 > nul
title Оптимизация
color 0D
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Запуск с правами администратора...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

:menu
cls
echo =======================================
echo           OPTIMIZATION SYSTEM          
echo =======================================
echo.
echo 1. Windows cache cleanup
echo 2. DNS-cache cleanup
echo 3. Ultimate Performance mode
echo 4. Disable CPU core parking
echo 5. Disable TCP
echo 6. Disable Windows services (safe)
echo 7. Disable animation Windows
echo 8. Exit 
echo.
echo =======================================
set /p choice=Choise option: 

if "%choice%"=="1" goto clean
if "%choice%"=="2" goto dns 
if "%choice%"=="3" goto UP
if "%choice%"=="4" goto cpu
if "%choice%"=="5" goto tcp
if "%choice%"=="6" goto win
if "%choice%"=="7" goto anim
if "%choice%"=="8" exit

echo Incorrect choice!
pause
goto menu

:clean
cls
echo Windows cache cleanup...
del /s /f /q %temp%\*
del /s /f /q C:\Windows\Temp\*
echo Done!
pause
goto menu

:dns
cls
echo DNS-cache cleanup...
ipconfig /flushdns
echo Done!
pause
goto menu

:UP
cls
echo Ultimate Performance mode...
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg /setactive e9a42b02-d5df-448d-aa00-03f14749eb61
echo Done!
pause
goto menu

:cpu
cls
echo Disable CPU core parking...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\0cc5b647-c1df-4637-891a-dec35c318583" /v ValueMax /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-82be-4824-96c1-47b60b740d00\ea062031-0e34-4ff1-9b6d-eb1059334028" /v ValueMax /t REG_DWORD /d 0 /f
echo Done!
pause
goto menu

:tcp
cls
echo Disable TCP...
netsh int tcp set global autotuninglevel=disabled >nul
netsh int tcp set global rss=enabled >nul
echo Done!
pause
goto menu

:win
cls
echo Disable Windows services...
echo Disagnostic...
sc stop DiagTrack >nul 2>&1
sc config DiagTrack start= disabled
echo Done!
echo Disable fax services..
sc stop Fax >nul 2>&1
sc config Fax start= disabled
echo Done!
echo Disable biometry...
sc stop WbioSrvc >nul 2>&1
sc config WbioSrvc start= disabled
echo Done!
echo Disable Remote Registry...
sc stop RemoteRegistry >nul 2>&1
sc config RemoteRegistry start= disabled
echo Done!
echo Disable service card...
sc stop MapsBroker >nul 2>&1
sc config MapsBroker start= disabled
echo Done!
echo Disable service XBOX...
sc stop XblGameSave >nul 2>&1
sc config XblGameSave start= disabled
echo Done!
pause
goto menu

:anim
cls
echo Disable animations Windows...
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f
echo Done!
pause
goto menu


