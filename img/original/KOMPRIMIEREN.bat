@echo off
setlocal
cd /d "%~dp0"

rem === Einstellungen ===
set "ZIEL=600"
set "QUALITAET=95"

where magick >nul 2>nul
if errorlevel 1 (
    echo ImageMagick wurde nicht gefunden. Es wird fuer WebP-Ausgabe benoetigt.
    echo.
    echo Installation per Eingabeaufforderung:
    echo     winget install ImageMagick.ImageMagick
    echo oder Download: https://imagemagick.org/script/download.php
    echo.
    pause
    exit /b 1
)

for %%F in (*.jpg *.jpeg *.png *.bmp *.gif *.tif *.tiff *.webp) do call :verarbeite "%%F"
exit /b 0

:verarbeite
set "W="
set "H="
for /f "tokens=1,2" %%a in ('magick identify -format "%%w %%h" "%~1[0]"') do (
    set "W=%%a"
    set "H=%%b"
)
if not defined W exit /b 1

if %W% LSS %H% (set /a KURZ=W) else (set /a KURZ=H)

set "RESIZE="
if %KURZ% GTR %ZIEL% set "RESIZE=-resize %ZIEL%x%ZIEL%^^"

magick "%~1[0]" -auto-orient %RESIZE% -quality %QUALITAET% "..\%~n1.webp"
exit /b 0