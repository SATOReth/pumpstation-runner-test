@echo off
rem PumpStation runner test: Play entry.
rem Reads the game folder from game-dir.txt (written by the launcher), checks the setup ran,
rem logs what it sees, and starts DOSBox on RUNME.BAT in the game folder (mounted as C:).
setlocal
chcp 65001 > nul
set "HERE=%~dp0"
set "LOG=%HERE%play-log.txt"
set "GAMEDIR="
set /p GAMEDIR=<"%HERE%game-dir.txt"
if "%GAMEDIR:~-1%"=="\" set "GAMEDIR=%GAMEDIR:~0,-1%"
> "%LOG%" echo play.cmd %DATE% %TIME% as %USERNAME%
>> "%LOG%" echo GAMEDIR=%GAMEDIR%
>> "%LOG%" echo PS_TEST_MODE=%PS_TEST_MODE%
>> "%LOG%" echo LOCALAPPDATA=%LOCALAPPDATA%
if exist "%HERE%setup-done.txt" (>> "%LOG%" echo SETUP=done) else (>> "%LOG%" echo SETUP=missing)
if "%GAMEDIR%"=="SETUP-OVERWROTE-THIS" (>> "%LOG%" echo GAMEDIR_REWRITTEN=no& exit /b 4)
>> "%LOG%" echo GAMEDIR_REWRITTEN=yes
if not exist "%GAMEDIR%\RUNME.BAT" (>> "%LOG%" echo RUNME=missing& exit /b 5)
(> "%GAMEDIR%\HOSTWRITE.TXT" echo written by play.cmd) 2> nul
if exist "%GAMEDIR%\HOSTWRITE.TXT" (>> "%LOG%" echo HOST_WRITE=ok) else (>> "%LOG%" echo HOST_WRITE=failed)
set "DB="
for %%P in ("%HERE%dosbox.exe" "%HERE%..\dosbox.exe" "%HERE%..\dosbox-staging-v0.83.1\dosbox.exe") do if not defined DB if exist %%P set "DB=%%~fP"
if not defined DB (>> "%LOG%" echo DOSBOX=missing& exit /b 6)
>> "%LOG%" echo DOSBOX=%DB%
"%DB%" --noprimaryconf --nolocalconf --conf "%HERE%dosbox-ps.conf" --exit "%GAMEDIR%\RUNME.BAT"
>> "%LOG%" echo DOSBOX_EXIT=%ERRORLEVEL%
if exist "%GAMEDIR%\WRITE.TXT" (>> "%LOG%" echo DOS_WRITE=ok) else (>> "%LOG%" echo DOS_WRITE=failed)
if exist "%GAMEDIR%\SAVES\SLOT1.SAV" (>> "%LOG%" echo DOS_SAVE=ok) else (>> "%LOG%" echo DOS_SAVE=failed)
exit /b 0
