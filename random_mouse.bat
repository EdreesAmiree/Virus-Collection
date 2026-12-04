@echo off
REM ============================================================
REM  1) RANDOM MOUSE MOVER
REM  Jumps the cursor to random screen spots forever, no pause.
REM  Launches hidden + detached: closing this window does nothing.
REM  STOP:  taskkill /f /im powershell.exe
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; $b=[System.Windows.Forms.Screen]::PrimaryScreen.Bounds; while($true){ $x=Get-Random -Minimum $b.Left -Maximum $b.Right; $y=Get-Random -Minimum $b.Top -Maximum $b.Bottom; [System.Windows.Forms.Cursor]::Position=[System.Drawing.Point]::new($x,$y); Start-Sleep -Milliseconds (Get-Random -Minimum 20 -Maximum 120) }"

exit