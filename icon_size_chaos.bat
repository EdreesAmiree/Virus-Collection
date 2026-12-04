@echo off
REM ============================================================
REM  7) DESKTOP ICON SIZE CHAOS
REM  Shrinks your desktop icons to tiny, then blows them up huge,
REM  over and over, forever.
REM  STOP:  taskkill /f /im powershell.exe
REM  (icons stay at whatever size they were at when you killed it)
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "while($true){ foreach($s in 256,192,144,96,72,48,32,24,16){ Set-ItemProperty 'HKCU:\Control Panel\Desktop\WindowMetrics' -Name IconSize -Value $s; rundll32.exe user32.dll,UpdatePerUserSystemParameters; Start-Sleep -Milliseconds 300 } }"

exit