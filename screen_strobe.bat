@echo off
REM ============================================================
REM  9) SCREEN STROBE
REM  Covers the screen with a see-through overlay that flashes
REM  random colors many times per second, forever.
REM  STOP:  taskkill /f /im powershell.exe
REM  (it also shows up as a window called "PowerShell" you can close)
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; $f=New-Object Windows.Forms.Form; $f.FormBorderStyle='None'; $f.WindowState='Maximized'; $f.TopMost=$true; $f.Opacity=0.7; $f.BackColor='Black'; $t=New-Object Windows.Forms.Timer; $t.Interval=70; $t.Add_Tick({ $f.BackColor=[System.Drawing.Color]::FromArgb((Get-Random -Minimum 0 -Maximum 256),(Get-Random -Minimum 0 -Maximum 256),(Get-Random -Minimum 0 -Maximum 256)) }); $t.Start(); $f.ShowDialog()"

exit