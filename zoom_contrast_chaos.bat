@echo off
REM ============================================================
REM  4) ZOOM + CONTRAST CHAOS
REM  Opens Magnifier, then spams zoom in / zoom out and flips
REM  high-contrast mode on and off, forever.
REM  STOP:  taskkill /f /im powershell.exe
REM         taskkill /f /im Magnify.exe
REM ============================================================

start "" magnifier.exe
timeout /t 2 >nul

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$w=New-Object -ComObject WScript.Shell; while($true){ 1..6 | ForEach-Object { $w.SendKeys('^{+}'); Start-Sleep -Milliseconds 60 }; 1..6 | ForEach-Object { $w.SendKeys('^{-}'); Start-Sleep -Milliseconds 60 }; $w.SendKeys('%+{PRTSC}'); Start-Sleep -Milliseconds 300 }"

exit