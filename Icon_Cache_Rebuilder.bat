@echo off
setlocal EnableDelayedExpansion
title Icon Cache Rebuilder
cls
echo ==========================================
echo          ICON CACHE REBUILDER
echo ==========================================
echo.
echo Fixes missing, blank or wrong icons.
echo Explorer will close for a few seconds, so the taskbar and
echo the desktop will flash. Save your work first.
echo.
set "go="
set /p "go=Continue? (Y/N): "
if /i not "!go!"=="Y" exit /b

echo.
echo [1/4] Closing Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo [2/4] Deleting the icon cache...
attrib -h -s -r "%LocalAppData%\IconCache.db" >nul 2>&1
del /f /q "%LocalAppData%\IconCache.db" >nul 2>&1
attrib -h -s -r "%LocalAppData%\Microsoft\Windows\Explorer\iconcache_*.db" >nul 2>&1
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\iconcache_*.db" >nul 2>&1

echo [3/4] Deleting the thumbnail cache...
del /f /q "%LocalAppData%\Microsoft\Windows\Explorer\thumbcache_*.db" >nul 2>&1

echo [4/4] Restarting Explorer...
start "" explorer.exe
timeout /t 3 /nobreak >nul
ie4uinit.exe -show >nul 2>&1

echo.
echo ==========================================
echo  Done. Icons will rebuild over the next
echo  few seconds. If some are still wrong,
echo  restart the PC once.
echo ==========================================
echo.
pause
