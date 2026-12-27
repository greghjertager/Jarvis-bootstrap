@echo off
title Jarvis Voice Upgrade
echo Jarvis voice upgrade: installs Python (if needed) and the free edge-tts tool,
echo so Jarvis can speak in a natural neural voice (Thomas by default). Run once.
echo Note: with the upgrade, the spoken text is sent to Microsoft's online speech service.
echo.
set "PYEXE="
where py >nul 2>nul && set "PYEXE=py -3"
if not defined PYEXE (
  for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do if exist "%%D\python.exe" set "PYEXE="%%D\python.exe""
)
if not defined PYEXE (
  echo Python not found. Installing Python 3.12 with Windows' own installer, winget...
  echo Windows may ask you to accept the terms or approve the install. That's expected.
  winget install --id Python.Python.3.12 -e --scope user
  for /d %%D in ("%LOCALAPPDATA%\Programs\Python\Python3*") do if exist "%%D\python.exe" set "PYEXE="%%D\python.exe""
)
if not defined PYEXE (
  echo.
  echo Couldn't find Python after installing. Close this window, open it again, and re-run.
  echo If it still fails, tell Jarvis exactly what this window says.
  pause
  exit /b 1
)
echo.
echo Installing edge-tts...
%PYEXE% -m pip install --user --upgrade edge-tts
echo.
echo Testing the Thomas voice...
%PYEXE% -m edge_tts --voice en-GB-ThomasNeural --rate=-5%% --text "Good evening. The upgrade is complete." --write-media "%TEMP%\jarvis-test.mp3"
if exist "%TEMP%\jarvis-test.mp3" (
  start "" "%TEMP%\jarvis-test.mp3"
  echo.
  echo Done. You should hear Thomas now. Close and reopen "Jarvis Voice On" to use him.
) else (
  echo.
  echo The test didn't produce audio. Check the internet connection and tell Jarvis what this window says.
)
echo.
pause
