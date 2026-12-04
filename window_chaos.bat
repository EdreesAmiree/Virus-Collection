@echo off
REM ============================================================
REM  8) WINDOW CHAOS
REM  Grabs every open window and hurls it to a random position at
REM  a random size, forever. Everything on screen fights for space.
REM  STOP:  taskkill /f /im powershell.exe
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class W { [DllImport(""user32.dll"")] public static extern bool MoveWindow(IntPtr h,int x,int y,int w,int hh,bool r); }'; $r=New-Object Random; while($true){ Get-Process | Where-Object { $_.MainWindowHandle -ne 0 } | ForEach-Object { [W]::MoveWindow($_.MainWindowHandle, $r.Next(-150,1300), $r.Next(-150,800), $r.Next(220,900), $r.Next(160,600), $true) }; Start-Sleep -Milliseconds 400 }"

exit