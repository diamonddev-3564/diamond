@echo off
title Fortnite Season Installer
color 0A

:menu
cls
echo ============================================
echo         Diamond Installer
echo ============================================
echo.
echo [1] Fortnite --- 12.41 --- Release -- Windows
echo [0] exit
echo.

set /p choice=Auswahl: 

if "%choice%"=="1" goto install1241
if "%choice%"=="0" exit

echo Ungueltige Auswahl.
pause
goto menu

:install1241
cls
echo Fortnite 12.41 Installation
echo.

set /p installpath=Installationspfad eingeben (z.B. C:\Games\Fortnite): 

if not exist "%installpath%" (
    mkdir "%installpath%"
)

echo.
echo Lade Dateien herunter...
curl -L "https://cdn.cbn.lol/12.41" -o "%installpath%\Fortnite_12.41.zip"

echo.
echo Download abgeschlossen.
echo Datei gespeichert unter:
echo %installpath%\Fortnite_12.41.zip
echo.

pause
goto menu