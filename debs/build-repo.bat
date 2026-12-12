
@echo off
title iTweakerDev Repo Builder

cd /d "%~dp0"

echo Generating repository indexes...

wsl bash -c "cd '/mnt/c/Users/alexa/OneDrive/Dokumenty/repo/repo' && dpkg-scanpackages -m debs /dev/null > Packages && gzip -9 -c Packages > Packages.gz && bzip2 -9 -c Packages > Packages.bz2"

if errorlevel 1 (
    echo.
    echo ERROR: Repository generation failed!
    pause
    exit /b 1
)

echo.
echo SUCCESS! Packages files generated.
echo.
pause
