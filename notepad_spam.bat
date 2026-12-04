@echo off
REM ============================================================
REM  5) NOTEPAD SPAM
REM  Opens a new Notepad window forever.
REM  Too fast? Raise the sleep value below (800 = 0.8 sec).
REM  On Windows 11 Notepad may stack them as tabs instead of windows.
REM  STOP:  taskkill /f /im powershell.exe
REM         taskkill /f /im notepad.exe
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "while($true){ Start-Process notepad; Start-Sleep -Milliseconds 800 }"

exit