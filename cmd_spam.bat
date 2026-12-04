@echo off
REM ============================================================
REM  6) CMD SPAM
REM  Opens a new command prompt window forever.
REM  This one is the heaviest - raise the sleep value if the PC chokes.
REM  STOP:  taskkill /f /im powershell.exe
REM         taskkill /f /im cmd.exe   (careful: kills YOUR cmd windows too)
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "while($true){ Start-Process cmd; Start-Sleep -Milliseconds 1000 }"

exit