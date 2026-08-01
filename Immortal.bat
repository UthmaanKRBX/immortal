@echo off
title Poppy Launcher
set "vbsFile=%temp%\poppy_msg.vbs"

:START_MENU
cls
echo =========================================
echo             POPPY LAUNCHER              
echo =========================================
echo.
echo    [ Click the Button Below to Start ]
echo.
echo =========================================
echo.
pause

:: Popup 1: Are you ready for poppy hehe
echo result = MsgBox("Are you ready for poppy hehe", 4, "Poppy") > "%vbsFile%"
echo WScript.Echo result >> "%vbsFile%"
for /f %%A in ('cscript //nologo "%vbsFile%"') do set "choice1=%%A"

:: 6 = Yes, 7 = No
if "%choice1%"=="6" goto LAUNCH_POPPY
if "%choice1%"=="7" goto BROWSER_ROUTE
goto START_MENU

:LAUNCH_POPPY
cls
echo Launching Poppy Playtime via Steam...
:: Starts Poppy Playtime Chapter 1 using Steam URL Protocol
start "" "steam://rungameid/1721470"
del "%vbsFile%" >nul 2>&1
exit

:BROWSER_ROUTE
cls
echo Opening video...
:: Opens the requested YouTube video in default browser
start "" "https://www.youtube.com/watch?v=tS92P9PWNfU"

echo Waiting 10 seconds...
:: Delays exactly 10 seconds before continuing
timeout /t 10 /nobreak >nul

:: Popup 2: now?
echo result = MsgBox("now?", 4, "Poppy") > "%vbsFile%"
echo WScript.Echo result >> "%vbsFile%"
for /f %%A in ('cscript //nologo "%vbsFile%"') do set "choice2=%%A"

if "%choice2%"=="6" goto LAUNCH_POPPY
if "%choice2%"=="7" goto SHUTDOWN_SEQUENCE
goto START_MENU

:SHUTDOWN_SEQUENCE
cls
:: Popup 3: bye bye to ur pc hehe!!!
echo MsgBox "bye bye to ur pc hehe!!!", 0, "Poppy" > "%vbsFile%"
cscript //nologo "%vbsFile%" >nul

:: Triggers system shutdown with a 10 second delay window
shutdown /s /t 10
del "%vbsFile%" >nul 2>&1
exit
