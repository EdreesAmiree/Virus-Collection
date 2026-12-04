@echo off
REM ============================================================
REM  3) SOUND LOOP
REM  Plays a WAV over and over, overlapping itself, forever.
REM  >>> CHANGE THE SOUND: put your own full .wav path in SOUND= <<<
REM  WAV only (SoundPlayer cannot play mp3). Turn system volume up.
REM  STOP:  taskkill /f /im powershell.exe
REM ============================================================

set "SOUND=C:\Windows\Media\Alarm01.wav"

if not exist "%SOUND%" (
    echo Sound file not found:
    echo %SOUND%
    pause
    exit /b
)

start "" /b powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$p=New-Object Media.SoundPlayer '%SOUND%'; while($true){ $p.Play(); Start-Sleep -Milliseconds 120 }"

exit